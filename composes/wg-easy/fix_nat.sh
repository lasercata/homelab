#!/usr/bin/env bash

out_interf=$(ip route show default | awk '{print $5; exit}');

# Delete the 'eth0' rule
iptables -t nat -D POSTROUTING -s 10.8.0.0/24 -o eth0 -j MASQUERADE 2>/dev/null;

# Add the rule if it does not already exists
iptables -t nat -C POSTROUTING -s 10.8.0.0/24 -o "$out_interf" -j MASQUERADE 2>/dev/null || \
    iptables -t nat -A POSTROUTING -s 10.8.0.0/24 -o "$out_interf" -j MASQUERADE;
