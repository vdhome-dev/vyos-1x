<!-- include start from interface/tunnel-parameters-tos.xml.i -->
<leafNode name="tos">
  <properties>
    <help>Specifies TOS value to use in outgoing packets</help>
    <valueHelp>
      <format>u32:0-99</format>
      <description>Type of Service (TOS)</description>
    </valueHelp>
    <valueHelp>
      <format>inherit</format>
      <description>Copy the value of the encapsulated packet</description>
    </valueHelp>
    <constraint>
      <regex>(inherit)</regex>
      <validator name="numeric" argument="--range 0-99"/>
    </constraint>
    <constraintErrorMessage>TOS must be between 0 and 99, or inherit</constraintErrorMessage>
  </properties>
  <defaultValue>inherit</defaultValue>
</leafNode>
<!-- include end -->
