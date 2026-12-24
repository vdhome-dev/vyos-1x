<!-- include start from bgp/neighbor-tcp-mss.xml.i -->
<leafNode name="tcp-mss">
  <properties>
    <help>TCP maximum segment size of the BGP session</help>
    <valueHelp>
      <format>u32:1-65535</format>
      <description>Maximum segment size in bytes</description>
    </valueHelp>
    <constraint>
      <validator name="numeric" argument="--range 1-65535"/>
    </constraint>
  </properties>
</leafNode>
<!-- include end -->
