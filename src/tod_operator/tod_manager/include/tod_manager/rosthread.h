// rosthread.h
#pragma once
#include <ros/ros.h>
#include <tod_msgs/Status.h>
#include <tod_msgs/ControlCmd.h>
#include <tod_msgs/ProbeVehicleData.h>
#include <mutex>
#include <string>
#include <type_traits>

class rosloop_manager {
public:
    rosloop_manager() = default;

    // opt_mutex: 공유 메시지 보호용(선택), hz: 퍼블리시 주기
    template <class Msg>
    void ros_run_spin_loop(const std::string& node_name,
                           const std::string& topic_name,
                           Msg* msg,
                           bool* ros_terminated,
                           std::mutex* opt_mutex = nullptr,
                           double hz = 20.0)
    {
        (void)node_name; // 여기서 node_name은 사용하지 않지만 시그니처 유지
        ros::NodeHandle nh;
        ros::Publisher pub_msg = nh.advertise<Msg>(topic_name, 10);
        ros::Rate r(hz);

        // Status 전용 시퀀스 카운터(운영자/차량 헤더 따로 관리)
        static uint32_t seq_op  = 0;
        static uint32_t seq_veh = 0;

        while (ros::ok()) {
            const auto now = ros::Time::now();

            // Msg가 tod_msgs::Status일 때만 헤더 채우기
            if constexpr (std::is_same<Msg, tod_msgs::Status>::value) {
                auto fill_and_pub = [&](){
                    // 포인터이므로 -> 사용
                    msg->operator_header.seq   = ++seq_op;
                    msg->operator_header.stamp = now;

                    msg->vehicle_header.seq    = ++seq_veh;
                    msg->vehicle_header.stamp  = now;

                    pub_msg.publish(*msg);
                };

                if (opt_mutex) {
                    std::lock_guard<std::mutex> lk(*opt_mutex);
                    fill_and_pub();
                } else {
                    fill_and_pub();
                }
            } else {
                // 다른 메시지 타입은 그대로 퍼블리시
                if (opt_mutex) {
                    std::lock_guard<std::mutex> lk(*opt_mutex);
                    pub_msg.publish(*msg);
                } else {
                    pub_msg.publish(*msg);
                }
            }

            ros::spinOnce();
            r.sleep();
        }
        if (ros_terminated) *ros_terminated = true;
    }
};
