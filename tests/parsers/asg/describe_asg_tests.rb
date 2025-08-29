require 'fog/xml'
require 'fog/aws/parsers/auto_scaling/describe_auto_scaling_groups'

DESCRIBE_GROUPS_RESULT= <<-EOF
<DescribeAutoScalingGroupsResponse xmlns="https://autoscaling.amazonaws.com/doc/2011-01-01/">
  <DescribeAutoScalingGroupsResult>
    <AutoScalingGroups>
      <member>
        <AutoScalingGroupName>my-asg</AutoScalingGroupName>
        <AutoScalingGroupARN>arn:aws:autoscaling:us-east-1:123456789012:autoScalingGroup:12345678-1234-1234-1234-123456789012:autoScalingGroupName/my-asg</AutoScalingGroupARN>
        <LaunchConfigurationName>my-lc</LaunchConfigurationName>
        <LaunchTemplate />
        <MixedInstancesPolicy />
        <MinSize>2</MinSize>
        <MaxSize>10</MaxSize>
        <DesiredCapacity>2</DesiredCapacity>
        <DefaultCooldown>300</DefaultCooldown>
        <FLORP>300</FLORP>
        <AvailabilityZones>
          <member>us-east-1a</member>
          <member>us-east-1b</member>
        </AvailabilityZones>
        <LoadBalancerNames />
        <TargetGroupARNs />
        <HealthCheckType>ELB</HealthCheckType>
        <HealthCheckGracePeriod>300</HealthCheckGracePeriod>
        <Instances>
          <member>
            <ProtectedFromScaleIn>false</ProtectedFromScaleIn>
            <AvailabilityZone>us-east-1c</AvailabilityZone>
            <LaunchConfigurationName>my-lc</LaunchConfigurationName>
            <LaunchTemplate />
            <InstanceId>i-1234567890abcdef0</InstanceId>
            <InstanceType>t3.micro</InstanceType>
            <HealthStatus>Healthy</HealthStatus>
            <LifecycleState>InService</LifecycleState>
            <WeightedCapacity />
            <aNewField>
              <foo>1</foo>
              <bar>1</bar>
            </aNewField>
          </member>
        </Instances>
        <anotherNewField>
          <withManyMembers>
            <color>blue</color>
          </withManyMembers>
          <withManyMembers>
            <color>green</color>
          </withManyMembers>
          <withManyMembers>
            <color>black</color>
          </withManyMembers>
        </anotherNewField>
        <CreatedTime>2023-05-06T17:47:15.107Z</CreatedTime>
        <SuspendedProcesses />
        <PlacementGroup />
        <VPCZoneIdentifier>subnet-057fa0918fEXAMPLE,subnet-610acd08EXAMPLE</VPCZoneIdentifier>
        <EnabledMetrics />
        <Status />
        <Tags>
          <member>
            <ResourceId>my-asg</ResourceId>
            <PropagateAtLaunch>true</PropagateAtLaunch>
            <Value>test</Value>
            <Key>environment</Key>
            <ResourceType>auto-scaling-group</ResourceType>
          </member>
        </Tags>
        <TerminationPolicies>
          <member>Default</member>
        </TerminationPolicies>
        <NewInstancesProtectedFromScaleIn>false</NewInstancesProtectedFromScaleIn>
        <ServiceLinkedRoleARN>arn:aws:iam::123456789012:role/aws-service-role/autoscaling.amazonaws.com/AWSServiceRoleForAutoScaling</ServiceLinkedRoleARN>
        <MaxInstanceLifetime />
        <CapacityRebalance />
        <WarmPoolConfiguration />
        <WarmPoolSize />
        <DesiredCapacityType />
        <DefaultInstanceWarmup />
        <TrafficSources />
      </member>
    </AutoScalingGroups>
  </DescribeAutoScalingGroupsResult>
  <ResponseMetadata>
    <RequestId>7c6e177f-f082-11e1-ac58-3714bEXAMPLE</RequestId>
  </ResponseMetadata>
</DescribeAutoScalingGroupsResponse> 
EOF

Shindo.tests('AWS::AutoScaling | parsers | describe_autoscaling_groups', %w[auto_scaling aws parser]) do
  tests('parses the xml').formats(AWS::AutoScaling::Formats::BASIC) do
    parser = Nokogiri::XML::SAX::Parser.new(Fog::Parsers::AWS::AutoScaling::DescribeAutoScalingGroups.new)
    parser.parse(DESCRIBE_GROUPS_RESULT)
    parser.document.response
  end
end
