<!-- include start from pim/multicast-boundary.xml.i -->
<node name="multicast-boundary">
  <properties>
    <help>Multicast groups that may cross this interface</help>
  </properties>
  <children>
    <leafNode name="access-list">
      <properties>
        <help>Access-list of sources and groups accepted in joins</help>
        <valueHelp>
          <format>u32</format>
          <description>Access-list to apply (IPv4)</description>
        </valueHelp>
        <completionHelp>
          <path>policy access-list</path>
        </completionHelp>
        <constraint>
          <validator name="numeric" argument="--range 1-2699"/>
        </constraint>
      </properties>
    </leafNode>
    #include <include/policy/prefix-list.xml.i>
  </children>
</node>
<!-- include end -->
