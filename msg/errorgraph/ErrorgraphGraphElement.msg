# a node (a reporting component) or a topic that a node waits for
uint32 id                                     # unique within one Errorgraph message

uint8 type
uint8 TYPE_NODE = 0
uint8 TYPE_TOPIC = 1

# TYPE_NODE
mrs_msgs/ErrorgraphNodeID source_node
builtin_interfaces/Time stamp                 # its last report
bool not_reporting                            # no report for longer than the not-reporting delay
mrs_msgs/ErrorgraphError[] errors             # as reported, incl. the waits

# TYPE_TOPIC
string topic_name
mrs_msgs/ErrorgraphNodeID expected_publisher  # empty if unknown

# both
uint32[] waiting_for                          # ids of the elements this one waits for
bool error_root                               # one of the error roots (what GeneralRobotInfo.errors is made of)
