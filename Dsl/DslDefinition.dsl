<?xml version="1.0" encoding="utf-8"?>
<Dsl xmlns:dm0="http://schemas.microsoft.com/VisualStudio/2008/DslTools/Core" dslVersion="1.0.0.0" Id="a9fd5906-71d4-4f20-9d6f-5ed4bd958ae5" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.EARSRCNRRDERAWebBD" Name="EARSRCNRRDERAWebBD" DisplayName="EARSRCNRRDERAWebBD" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" ProductName="EARSRCNRRDERAWebBD" CompanyName="UPM_IPS" PackageGuid="9d69ec09-1166-47bc-a8bc-088c4fda621e" PackageNamespace="UPM_IPS.EARSRCNRRDERAWebBD" xmlns="http://schemas.microsoft.com/VisualStudio/2005/DslTools/DslDefinitionModel">
  <Classes>
    <DomainClass Id="f3e0ade9-9c60-4bf3-9264-5c62dcc34815" Description="The root in which all other elements are embedded. Appears as a diagram." Name="CanvasDERAWebBD" DisplayName="Canvas DERAWeb BD" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <Properties>
        <DomainProperty Id="f7a700ca-cac7-4d47-8474-91e00853b9c4" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CanvasDERAWebBD.Solution DERAWeb BD" Name="solutionDERAWebBD" DisplayName="Solution DERAWeb BD">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
      </Properties>
      <ElementMergeDirectives>
        <ElementMergeDirective>
          <Index>
            <DomainClassMoniker Name="Entity" />
          </Index>
          <LinkCreationPaths>
            <DomainPath>CanvasDERAWebBDHasEntities.Entities</DomainPath>
          </LinkCreationPaths>
        </ElementMergeDirective>
        <ElementMergeDirective>
          <Index>
            <DomainClassMoniker Name="Relation" />
          </Index>
          <LinkCreationPaths>
            <DomainPath>CanvasDERAWebBDHasRelations.Relations</DomainPath>
          </LinkCreationPaths>
        </ElementMergeDirective>
        <ElementMergeDirective>
          <Index>
            <DomainClassMoniker Name="PortalStyle" />
          </Index>
          <LinkCreationPaths>
            <DomainPath>CanvasDERAWebBDHasPortalStyle.PortalStyle</DomainPath>
          </LinkCreationPaths>
        </ElementMergeDirective>
      </ElementMergeDirectives>
    </DomainClass>
    <DomainClass Id="deab95a4-c8a6-4ac3-af0b-53759c498ab8" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Entity" Name="Entity" DisplayName="Entity" InheritanceModifier="Abstract" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <Properties>
        <DomainProperty Id="93c2d9d8-e707-443a-aed9-f6703528ad70" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Entity.Name" Name="Name" DisplayName="Name" DefaultValue="ENTITY">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
      </Properties>
      <ElementMergeDirectives>
        <ElementMergeDirective>
          <Index>
            <DomainClassMoniker Name="PageStyle" />
          </Index>
          <LinkCreationPaths>
            <DomainPath>EntityHasPageStyle.PageStyle</DomainPath>
          </LinkCreationPaths>
        </ElementMergeDirective>
        <ElementMergeDirective>
          <Index>
            <DomainClassMoniker Name="AttributeEntity" />
          </Index>
          <LinkCreationPaths>
            <DomainPath>EntityHasAttributeEntity.AttributeEntity</DomainPath>
          </LinkCreationPaths>
        </ElementMergeDirective>
        <ElementMergeDirective>
          <Index>
            <DomainClassMoniker Name="AttributeKey" />
          </Index>
          <LinkCreationPaths>
            <DomainPath>EntityHasAttributeKey.AttributeKey</DomainPath>
          </LinkCreationPaths>
        </ElementMergeDirective>
      </ElementMergeDirectives>
    </DomainClass>
    <DomainClass Id="63221aa0-20cb-4779-b75f-40e0a6510a54" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Attribute" Name="Attribute" DisplayName="Attribute" InheritanceModifier="Abstract" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <Properties>
        <DomainProperty Id="684b1f83-8ca1-4943-a40d-5b924de2a3a2" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Attribute.Name" Name="Name" DisplayName="Name">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="682c2fd4-da3d-4b6a-85df-1477cbd4d567" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Attribute.Data Type" Name="DataType" DisplayName="Data Type">
          <Type>
            <DomainEnumerationMoniker Name="DataTypesEnum" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="9e2e3295-1f39-40de-92db-65528069e440" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Attribute.Is Nullable" Name="IsNullable" DisplayName="Is Nullable">
          <Type>
            <ExternalTypeMoniker Name="/System/Boolean" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="eb1fb7c5-4924-44b2-b879-17ae7f342e72" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Attribute.Allow Duplicates" Name="AllowDuplicates" DisplayName="Allow Duplicates">
          <Type>
            <ExternalTypeMoniker Name="/System/Boolean" />
          </Type>
        </DomainProperty>
      </Properties>
      <ElementMergeDirectives>
        <ElementMergeDirective>
          <Index>
            <DomainClassMoniker Name="DomainConstraint" />
          </Index>
          <LinkCreationPaths>
            <DomainPath>AttributeHasDomainConstraint.DomainConstraint</DomainPath>
          </LinkCreationPaths>
        </ElementMergeDirective>
        <ElementMergeDirective>
          <Index>
            <DomainClassMoniker Name="FieldStyle" />
          </Index>
          <LinkCreationPaths>
            <DomainPath>AttributeHasFieldStyle.FieldStyle</DomainPath>
          </LinkCreationPaths>
        </ElementMergeDirective>
      </ElementMergeDirectives>
    </DomainClass>
    <DomainClass Id="2e42fc6c-e9c1-4429-9b2e-25e1be920e10" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AttributeEntity" Name="AttributeEntity" DisplayName="Attribute Entity" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <BaseClass>
        <DomainClassMoniker Name="Attribute" />
      </BaseClass>
    </DomainClass>
    <DomainClass Id="10b49f98-be18-46bb-a179-5c7a804ed5ee" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Relation" Name="Relation" DisplayName="Relation" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <Properties>
        <DomainProperty Id="1156680d-90e7-45f5-84ed-be7a74aff1c0" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Relation.Name" Name="Name" DisplayName="Name">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
      </Properties>
      <ElementMergeDirectives>
        <ElementMergeDirective>
          <Index>
            <DomainClassMoniker Name="AttributeRelation" />
          </Index>
          <LinkCreationPaths>
            <DomainPath>RelationHasAttributeRelation.AttributeRelation</DomainPath>
          </LinkCreationPaths>
        </ElementMergeDirective>
      </ElementMergeDirectives>
    </DomainClass>
    <DomainClass Id="522d0c25-8e7b-40e8-9eb0-c21e62dc55aa" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AttributeKey" Name="AttributeKey" DisplayName="Attribute Key" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <BaseClass>
        <DomainClassMoniker Name="Attribute" />
      </BaseClass>
    </DomainClass>
    <DomainClass Id="73953733-b208-4854-b10f-13b0b6d9902c" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AttributeRelation" Name="AttributeRelation" DisplayName="Attribute Relation" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <BaseClass>
        <DomainClassMoniker Name="Attribute" />
      </BaseClass>
    </DomainClass>
    <DomainClass Id="ff92cbe2-70aa-4ebf-bc7e-2096c409ae17" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.DomainConstraint" Name="DomainConstraint" DisplayName="Domain Constraint" InheritanceModifier="Abstract" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" />
    <DomainClass Id="b4c0745b-d609-4000-acfa-a7a06babfb97" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.RangeConstraint" Name="RangeConstraint" DisplayName="Range Constraint" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <BaseClass>
        <DomainClassMoniker Name="DomainConstraint" />
      </BaseClass>
      <Properties>
        <DomainProperty Id="12820b6b-e963-40be-9c5e-656ebe3f200c" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.RangeConstraint.Min Value" Name="MinValue" DisplayName="Min Value">
          <Type>
            <ExternalTypeMoniker Name="/System/Int32" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="d22d9428-1f7c-46f4-8200-03260dee3703" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.RangeConstraint.Max Value" Name="MaxValue" DisplayName="Max Value">
          <Type>
            <ExternalTypeMoniker Name="/System/Int32" />
          </Type>
        </DomainProperty>
      </Properties>
    </DomainClass>
    <DomainClass Id="8e013652-a7fe-498d-98d8-e3c3a66173af" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.EnumConstraint" Name="EnumConstraint" DisplayName="Enum Constraint" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <BaseClass>
        <DomainClassMoniker Name="DomainConstraint" />
      </BaseClass>
      <Properties>
        <DomainProperty Id="12780cda-0c17-4044-b432-3dc5011ae276" Description="Enum List. separated by commas" Name="ValuesList" DisplayName="Values List">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
      </Properties>
    </DomainClass>
    <DomainClass Id="1be2a486-6cbe-47bc-a0af-0bfb163f3ba2" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.DateConstraint" Name="DateConstraint" DisplayName="Date Constraint" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <BaseClass>
        <DomainClassMoniker Name="DomainConstraint" />
      </BaseClass>
      <Properties>
        <DomainProperty Id="5c51e597-adcc-4c0c-9623-cc9e1a1380e0" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.DateConstraint.Min Date" Name="MinDate" DisplayName="Min Date">
          <Type>
            <ExternalTypeMoniker Name="/System/DateTime" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="ac614c4e-5cd6-41ed-9061-53616a3ee12c" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.DateConstraint.Max Date" Name="MaxDate" DisplayName="Max Date">
          <Type>
            <ExternalTypeMoniker Name="/System/DateTime" />
          </Type>
        </DomainProperty>
      </Properties>
    </DomainClass>
    <DomainClass Id="372e69d9-d4b7-4a18-92bb-59d1211df5db" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PortalStyle" Name="PortalStyle" DisplayName="Portal Style" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <Properties>
        <DomainProperty Id="f9c1bc25-e2d3-4982-a0d8-cbbdc7e2c794" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PortalStyle.Background Color" Name="BackgroundColor" DisplayName="Background Color">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="f5d2acb1-b26b-4939-8369-3a81fedf4512" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PortalStyle.Title Text" Name="TitleText" DisplayName="Title Text">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="6346c80b-ec59-4e1d-9a7f-ef781829cca0" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PortalStyle.Title Color" Name="TitleColor" DisplayName="Title Color">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="e60165bd-0745-4706-a142-4345b2b6084c" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PortalStyle.Title Size" Name="TitleSize" DisplayName="Title Size">
          <Type>
            <ExternalTypeMoniker Name="/System/Int32" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="ecf0a70d-2443-40fa-a8bc-2a4ffb84ec7c" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PortalStyle.Title Font" Name="TitleFont" DisplayName="Title Font">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="8219600f-f879-4c74-850b-8491df3fdd47" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PortalStyle.Title Alignment" Name="TitleAlignment" DisplayName="Title Alignment">
          <Type>
            <DomainEnumerationMoniker Name="AlignmentEnum" />
          </Type>
        </DomainProperty>
      </Properties>
    </DomainClass>
    <DomainClass Id="ac53e782-2290-4f78-bfaa-bc97ac1893e1" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PageStyle" Name="PageStyle" DisplayName="Page Style" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <Properties>
        <DomainProperty Id="e5105b06-1876-4e95-84ac-cea9d46661be" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PageStyle.Title Color" Name="TitleColor" DisplayName="Title Color">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="54793cf4-0265-4589-afb8-e6a5ed63343d" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PageStyle.Title Size" Name="TitleSize" DisplayName="Title Size">
          <Type>
            <ExternalTypeMoniker Name="/System/Int32" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="0adcc470-e0f9-4548-a74a-c6275f4ee29b" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PageStyle.Title Font" Name="TitleFont" DisplayName="Title Font">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="a90f64d8-662d-4ee3-8124-6f3e8f504e59" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PageStyle.Title Alignment" Name="TitleAlignment" DisplayName="Title Alignment">
          <Type>
            <DomainEnumerationMoniker Name="AlignmentEnum" />
          </Type>
        </DomainProperty>
      </Properties>
    </DomainClass>
    <DomainClass Id="2a6ab8b7-1b41-4901-9992-3822b9e38418" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.FieldStyle" Name="FieldStyle" DisplayName="Field Style" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <Properties>
        <DomainProperty Id="74289992-21ec-4417-a153-cb54526d2d5c" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.FieldStyle.Label Color" Name="LabelColor" DisplayName="Label Color">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="af8413a6-7786-4ff1-ac37-3535a4e5bfce" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.FieldStyle.Label Size" Name="LabelSize" DisplayName="Label Size">
          <Type>
            <ExternalTypeMoniker Name="/System/Int32" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="706ab737-89a4-4134-9a87-a0e195336629" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.FieldStyle.Label Font" Name="LabelFont" DisplayName="Label Font">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="f9972dee-e0b5-4772-be97-89d25e121fab" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.FieldStyle.Label Alignment" Name="LabelAlignment" DisplayName="Label Alignment">
          <Type>
            <DomainEnumerationMoniker Name="AlignmentEnum" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="2ca155d3-62d6-4c74-b0f6-ecbfb4e9cf3f" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.FieldStyle.Input Format" Name="InputFormat" DisplayName="Input Format">
          <Type>
            <DomainEnumerationMoniker Name="InputTypeEnum" />
          </Type>
        </DomainProperty>
      </Properties>
    </DomainClass>
    <DomainClass Id="b9c348bd-a382-467b-96ef-910174d2c244" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.WeakEntity" Name="WeakEntity" DisplayName="Weak Entity" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <BaseClass>
        <DomainClassMoniker Name="Entity" />
      </BaseClass>
    </DomainClass>
    <DomainClass Id="a8df1afc-aae0-4cf1-8ac5-d193f99192fe" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.StrongEntity" Name="StrongEntity" DisplayName="Strong Entity" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <BaseClass>
        <DomainClassMoniker Name="Entity" />
      </BaseClass>
    </DomainClass>
    <DomainClass Id="0ae7216b-174c-488f-8264-d136de8f88b4" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.WeakRelation" Name="WeakRelation" DisplayName="Weak Relation" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <BaseClass>
        <DomainClassMoniker Name="Relation" />
      </BaseClass>
    </DomainClass>
    <DomainClass Id="0d846429-f4e3-4d97-86a6-0a7624fdbfc8" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.LenghtConstraint" Name="LenghtConstraint" DisplayName="Lenght Constraint" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <BaseClass>
        <DomainClassMoniker Name="DomainConstraint" />
      </BaseClass>
      <Properties>
        <DomainProperty Id="522a811c-e4ec-4cc7-823b-fb53173555af" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.LenghtConstraint.Lenght" Name="Lenght" DisplayName="Lenght">
          <Type>
            <ExternalTypeMoniker Name="/System/Int32" />
          </Type>
        </DomainProperty>
      </Properties>
    </DomainClass>
  </Classes>
  <Relationships>
    <DomainRelationship Id="e92f7750-4781-4328-94b1-6fa91aee85f5" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CanvasDERAWebBDHasEntities" Name="CanvasDERAWebBDHasEntities" DisplayName="Canvas DERAWeb BDHas Entities" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" IsEmbedding="true">
      <Source>
        <DomainRole Id="d9b1ec85-37ab-4cea-8cc2-b14e1af465cc" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CanvasDERAWebBDHasEntities.CanvasDERAWebBD" Name="CanvasDERAWebBD" DisplayName="Canvas DERAWeb BD" PropertyName="Entities" PropagatesCopy="PropagatesCopyToLinkAndOppositeRolePlayer" PropertyDisplayName="Entities">
          <RolePlayer>
            <DomainClassMoniker Name="CanvasDERAWebBD" />
          </RolePlayer>
        </DomainRole>
      </Source>
      <Target>
        <DomainRole Id="3c0d7dec-687e-4fa7-8931-f2f790f2cd1d" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CanvasDERAWebBDHasEntities.Entity" Name="Entity" DisplayName="Entity" PropertyName="CanvasDERAWebBD" Multiplicity="One" PropagatesDelete="true" PropertyDisplayName="Canvas DERAWeb BD">
          <RolePlayer>
            <DomainClassMoniker Name="Entity" />
          </RolePlayer>
        </DomainRole>
      </Target>
    </DomainRelationship>
    <DomainRelationship Id="8ad5d392-9c25-45f1-a33f-d5351add0cdc" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CanvasDERAWebBDHasRelations" Name="CanvasDERAWebBDHasRelations" DisplayName="Canvas DERAWeb BDHas Relations" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" IsEmbedding="true">
      <Source>
        <DomainRole Id="fd3407b8-38c0-450b-b484-d0508d9eec36" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CanvasDERAWebBDHasRelations.CanvasDERAWebBD" Name="CanvasDERAWebBD" DisplayName="Canvas DERAWeb BD" PropertyName="Relations" PropagatesCopy="PropagatesCopyToLinkAndOppositeRolePlayer" PropertyDisplayName="Relations">
          <RolePlayer>
            <DomainClassMoniker Name="CanvasDERAWebBD" />
          </RolePlayer>
        </DomainRole>
      </Source>
      <Target>
        <DomainRole Id="5578dcb7-20bb-4fd7-98c9-e48d358a443c" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CanvasDERAWebBDHasRelations.Relation" Name="Relation" DisplayName="Relation" PropertyName="CanvasDERAWebBD" Multiplicity="One" PropagatesDelete="true" PropertyDisplayName="Canvas DERAWeb BD">
          <RolePlayer>
            <DomainClassMoniker Name="Relation" />
          </RolePlayer>
        </DomainRole>
      </Target>
    </DomainRelationship>
    <DomainRelationship Id="9fa7ec9f-2105-47ef-8076-f3a6f7f577dc" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Left_Re_En" Name="Left_Re_En" DisplayName="Left_ Re_ En" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <Properties>
        <DomainProperty Id="ba464325-ccc4-4983-895e-af12489c1dff" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Left_Re_En.Cardinality" Name="Left_Cardinality" DisplayName="Cardinality">
          <Type>
            <DomainEnumerationMoniker Name="CardinalityEnum" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="72aeae09-25f8-45ca-b132-155f81771515" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Left_Re_En.Role" Name="Left_Role" DisplayName="Role">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="ca8140c4-1262-4386-a56d-7f757787b326" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Left_Re_En.Left_ Cardinality Calc" Name="Left_CardinalityCalc" DisplayName="Left_ Cardinality Calc" Kind="Calculated" IsBrowsable="false" IsUIReadOnly="true">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
      </Properties>
      <Source>
        <DomainRole Id="a57a705f-750a-4163-a602-a180cea8f0f8" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Left_Re_En.Relation" Name="Relation" DisplayName="Relation" PropertyName="Left_Entities" Multiplicity="One" PropertyDisplayName="Left_ Entities">
          <RolePlayer>
            <DomainClassMoniker Name="Relation" />
          </RolePlayer>
        </DomainRole>
      </Source>
      <Target>
        <DomainRole Id="4ebe1220-6a6e-42a9-8804-881611ced422" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Left_Re_En.Left_Entity" Name="Left_Entity" DisplayName="Left_ Entity" PropertyName="Left_Relations" Multiplicity="OneMany" PropertyDisplayName="Left_ Relations">
          <RolePlayer>
            <DomainClassMoniker Name="Entity" />
          </RolePlayer>
        </DomainRole>
      </Target>
    </DomainRelationship>
    <DomainRelationship Id="730c5717-42c5-4809-955c-c0659c6a73a6" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Right_Re_En" Name="Right_Re_En" DisplayName="Right_ Re_ En" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
      <Properties>
        <DomainProperty Id="e3fc1080-663a-4b63-9cae-ca8d80546d38" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Right_Re_En.Cardinality" Name="Right_Cardinality" DisplayName="Cardinality">
          <Type>
            <DomainEnumerationMoniker Name="CardinalityEnum" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="c8382465-8e89-4962-b37d-daa1f5636cad" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Right_Re_En.Role" Name="Right_Role" DisplayName="Role">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
        <DomainProperty Id="9891bab1-4a7f-4cb2-b68a-4be13dd9f977" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Right_Re_En.Right_ Cardinality Calc" Name="Right_CardinalityCalc" DisplayName="Right_ Cardinality Calc" Kind="Calculated" IsBrowsable="false" IsUIReadOnly="true">
          <Type>
            <ExternalTypeMoniker Name="/System/String" />
          </Type>
        </DomainProperty>
      </Properties>
      <Source>
        <DomainRole Id="ebdd2606-66e8-49a6-b56c-19aebd2709fc" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Right_Re_En.Relation" Name="Relation" DisplayName="Relation" PropertyName="Right_Entities" Multiplicity="One" PropertyDisplayName="Right_ Entities">
          <RolePlayer>
            <DomainClassMoniker Name="Relation" />
          </RolePlayer>
        </DomainRole>
      </Source>
      <Target>
        <DomainRole Id="dbf20a65-982e-45e3-81d3-9140ee2adefd" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.Right_Re_En.Right_Entity" Name="Right_Entity" DisplayName="Right_ Entity" PropertyName="Right_Relations" Multiplicity="OneMany" PropertyDisplayName="Right_ Relations">
          <RolePlayer>
            <DomainClassMoniker Name="Entity" />
          </RolePlayer>
        </DomainRole>
      </Target>
    </DomainRelationship>
    <DomainRelationship Id="cf27cc8a-787f-4a83-8bb5-120b82004bc6" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AttributeHasDomainConstraint" Name="AttributeHasDomainConstraint" DisplayName="Attribute Has Domain Constraint" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" IsEmbedding="true">
      <Source>
        <DomainRole Id="e8a3b43f-3368-452a-bca6-e4a235e9a46d" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AttributeHasDomainConstraint.Attribute" Name="Attribute" DisplayName="Attribute" PropertyName="DomainConstraint" Multiplicity="ZeroOne" PropagatesCopy="PropagatesCopyToLinkAndOppositeRolePlayer" PropertyDisplayName="Domain Constraint">
          <RolePlayer>
            <DomainClassMoniker Name="Attribute" />
          </RolePlayer>
        </DomainRole>
      </Source>
      <Target>
        <DomainRole Id="2ded8372-1035-4781-b66d-39fe7e671fe8" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AttributeHasDomainConstraint.DomainConstraint" Name="DomainConstraint" DisplayName="Domain Constraint" PropertyName="Attribute" Multiplicity="One" PropagatesDelete="true" PropertyDisplayName="Attribute">
          <RolePlayer>
            <DomainClassMoniker Name="DomainConstraint" />
          </RolePlayer>
        </DomainRole>
      </Target>
    </DomainRelationship>
    <DomainRelationship Id="5954c13b-107c-4b93-963f-06331c5b0a45" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CanvasDERAWebBDHasPortalStyle" Name="CanvasDERAWebBDHasPortalStyle" DisplayName="Canvas DERAWeb BDHas Portal Style" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" IsEmbedding="true">
      <Source>
        <DomainRole Id="4d45ec46-3e97-42ae-8b3d-63bf73097adb" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CanvasDERAWebBDHasPortalStyle.CanvasDERAWebBD" Name="CanvasDERAWebBD" DisplayName="Canvas DERAWeb BD" PropertyName="PortalStyle" Multiplicity="ZeroOne" PropagatesCopy="PropagatesCopyToLinkAndOppositeRolePlayer" PropertyDisplayName="Portal Style">
          <RolePlayer>
            <DomainClassMoniker Name="CanvasDERAWebBD" />
          </RolePlayer>
        </DomainRole>
      </Source>
      <Target>
        <DomainRole Id="55064de9-7207-4123-81e6-9b06c4409f30" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CanvasDERAWebBDHasPortalStyle.PortalStyle" Name="PortalStyle" DisplayName="Portal Style" PropertyName="CanvasDERAWebBD" Multiplicity="One" PropagatesDelete="true" PropertyDisplayName="Canvas DERAWeb BD">
          <RolePlayer>
            <DomainClassMoniker Name="PortalStyle" />
          </RolePlayer>
        </DomainRole>
      </Target>
    </DomainRelationship>
    <DomainRelationship Id="325cd30a-330c-4162-bc08-75dab34573ca" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.EntityHasPageStyle" Name="EntityHasPageStyle" DisplayName="Entity Has Page Style" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" IsEmbedding="true">
      <Source>
        <DomainRole Id="a91ea663-d8ff-407d-912d-96f9cc8090f7" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.EntityHasPageStyle.Entity" Name="Entity" DisplayName="Entity" PropertyName="PageStyle" Multiplicity="ZeroOne" PropagatesCopy="PropagatesCopyToLinkAndOppositeRolePlayer" PropertyDisplayName="Page Style">
          <RolePlayer>
            <DomainClassMoniker Name="Entity" />
          </RolePlayer>
        </DomainRole>
      </Source>
      <Target>
        <DomainRole Id="6ed17e4c-f845-41c8-b7d6-823fe0cc4193" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.EntityHasPageStyle.PageStyle" Name="PageStyle" DisplayName="Page Style" PropertyName="Entity" Multiplicity="One" PropagatesDelete="true" PropertyDisplayName="Entity">
          <RolePlayer>
            <DomainClassMoniker Name="PageStyle" />
          </RolePlayer>
        </DomainRole>
      </Target>
    </DomainRelationship>
    <DomainRelationship Id="fbfb00b0-87cb-48e9-ad13-9a94bc2230e7" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AttributeHasFieldStyle" Name="AttributeHasFieldStyle" DisplayName="Attribute Has Field Style" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" IsEmbedding="true">
      <Source>
        <DomainRole Id="8c12cfef-4d48-4252-ad49-5a982755dbca" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AttributeHasFieldStyle.Attribute" Name="Attribute" DisplayName="Attribute" PropertyName="FieldStyle" Multiplicity="ZeroOne" PropagatesCopy="PropagatesCopyToLinkAndOppositeRolePlayer" PropertyDisplayName="Field Style">
          <RolePlayer>
            <DomainClassMoniker Name="Attribute" />
          </RolePlayer>
        </DomainRole>
      </Source>
      <Target>
        <DomainRole Id="2d6fdc16-f3a1-46aa-8654-cf2ce2ea9a0f" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AttributeHasFieldStyle.FieldStyle" Name="FieldStyle" DisplayName="Field Style" PropertyName="Attribute" Multiplicity="One" PropagatesDelete="true" PropertyDisplayName="Attribute">
          <RolePlayer>
            <DomainClassMoniker Name="FieldStyle" />
          </RolePlayer>
        </DomainRole>
      </Target>
    </DomainRelationship>
    <DomainRelationship Id="0b1c0505-7d47-4698-b305-28b32deb36b7" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.EntityHasAttributeEntity" Name="EntityHasAttributeEntity" DisplayName="Entity Has Attribute Entity" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" IsEmbedding="true">
      <Source>
        <DomainRole Id="ad8d7924-3804-4555-a729-db5ce29d0920" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.EntityHasAttributeEntity.Entity" Name="Entity" DisplayName="Entity" PropertyName="AttributeEntity" PropagatesCopy="PropagatesCopyToLinkAndOppositeRolePlayer" PropertyDisplayName="Attribute Entity">
          <RolePlayer>
            <DomainClassMoniker Name="Entity" />
          </RolePlayer>
        </DomainRole>
      </Source>
      <Target>
        <DomainRole Id="0a1c00fb-cffc-43e6-a036-53f67da584c6" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.EntityHasAttributeEntity.AttributeEntity" Name="AttributeEntity" DisplayName="Attribute Entity" PropertyName="Entity" Multiplicity="One" PropagatesDelete="true" PropertyDisplayName="Entity">
          <RolePlayer>
            <DomainClassMoniker Name="AttributeEntity" />
          </RolePlayer>
        </DomainRole>
      </Target>
    </DomainRelationship>
    <DomainRelationship Id="6a59c3af-f012-4135-84ae-74d552b3cf17" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.RelationHasAttributeRelation" Name="RelationHasAttributeRelation" DisplayName="Relation Has Attribute Relation" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" IsEmbedding="true">
      <Source>
        <DomainRole Id="f78b806f-11ca-47ad-98bf-39a647b8495f" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.RelationHasAttributeRelation.Relation" Name="Relation" DisplayName="Relation" PropertyName="AttributeRelation" PropagatesCopy="PropagatesCopyToLinkAndOppositeRolePlayer" PropertyDisplayName="Attribute Relation">
          <RolePlayer>
            <DomainClassMoniker Name="Relation" />
          </RolePlayer>
        </DomainRole>
      </Source>
      <Target>
        <DomainRole Id="bb4144ec-cf71-4f64-a74c-8a10a4f39470" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.RelationHasAttributeRelation.AttributeRelation" Name="AttributeRelation" DisplayName="Attribute Relation" PropertyName="Relation" Multiplicity="One" PropagatesDelete="true" PropertyDisplayName="Relation">
          <RolePlayer>
            <DomainClassMoniker Name="AttributeRelation" />
          </RolePlayer>
        </DomainRole>
      </Target>
    </DomainRelationship>
    <DomainRelationship Id="04a74ec7-aba6-46fc-aeb1-675e057f6ba6" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.EntityHasAttributeKey" Name="EntityHasAttributeKey" DisplayName="Entity Has Attribute Key" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" IsEmbedding="true">
      <Source>
        <DomainRole Id="e116e9db-6105-432f-beee-f49ccfa894e0" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.EntityHasAttributeKey.Entity" Name="Entity" DisplayName="Entity" PropertyName="AttributeKey" Multiplicity="One" PropagatesCopy="PropagatesCopyToLinkAndOppositeRolePlayer" PropertyDisplayName="Attribute Key">
          <RolePlayer>
            <DomainClassMoniker Name="Entity" />
          </RolePlayer>
        </DomainRole>
      </Source>
      <Target>
        <DomainRole Id="be3c9fe9-58d3-4dcc-b6d6-cc6f4f7468e0" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.EntityHasAttributeKey.AttributeKey" Name="AttributeKey" DisplayName="Attribute Key" PropertyName="Entity" Multiplicity="One" PropagatesDelete="true" PropertyDisplayName="Entity">
          <RolePlayer>
            <DomainClassMoniker Name="AttributeKey" />
          </RolePlayer>
        </DomainRole>
      </Target>
    </DomainRelationship>
  </Relationships>
  <Types>
    <ExternalType Name="DateTime" Namespace="System" />
    <ExternalType Name="String" Namespace="System" />
    <ExternalType Name="Int16" Namespace="System" />
    <ExternalType Name="Int32" Namespace="System" />
    <ExternalType Name="Int64" Namespace="System" />
    <ExternalType Name="UInt16" Namespace="System" />
    <ExternalType Name="UInt32" Namespace="System" />
    <ExternalType Name="UInt64" Namespace="System" />
    <ExternalType Name="SByte" Namespace="System" />
    <ExternalType Name="Byte" Namespace="System" />
    <ExternalType Name="Double" Namespace="System" />
    <ExternalType Name="Single" Namespace="System" />
    <ExternalType Name="Guid" Namespace="System" />
    <ExternalType Name="Boolean" Namespace="System" />
    <ExternalType Name="Char" Namespace="System" />
    <DomainEnumeration Name="CardinalityEnum" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CardinalityEnum">
      <Literals>
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CardinalityEnum.ZeroToMany" Name="ZeroToMany" Value="0" />
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CardinalityEnum.ZeroToOne" Name="ZeroToOne" Value="1" />
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CardinalityEnum.OneToMany" Name="OneToMany" Value="2" />
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.CardinalityEnum.OneToOne" Name="OneToOne" Value="3" />
      </Literals>
    </DomainEnumeration>
    <DomainEnumeration Name="DataTypesEnum" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.DataTypesEnum">
      <Literals>
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.DataTypesEnum.Integer" Name="Integer" Value="0" />
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.DataTypesEnum.Double" Name="Double" Value="1" />
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.DataTypesEnum.Date" Name="Date" Value="2" />
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.DataTypesEnum.String" Name="String" Value="3" />
      </Literals>
    </DomainEnumeration>
    <DomainEnumeration Name="AlignmentEnum" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AlignmentEnum">
      <Literals>
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AlignmentEnum.Left" Name="Left" Value="0" />
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AlignmentEnum.Center" Name="Center" Value="1" />
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AlignmentEnum.Right" Name="Right" Value="2" />
      </Literals>
    </DomainEnumeration>
    <DomainEnumeration Name="InputTypeEnum" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.InputTypeEnum">
      <Literals>
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.InputTypeEnum.TextBox" Name="TextBox" Value="0" />
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.InputTypeEnum.TextArea" Name="TextArea" Value="1" />
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.InputTypeEnum.Checkbox" Name="Checkbox" Value="2" />
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.InputTypeEnum.RadioButton" Name="RadioButton" Value="3" />
        <EnumerationLiteral Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.InputTypeEnum.DropdownList" Name="DropdownList" Value="4" />
      </Literals>
    </DomainEnumeration>
  </Types>
  <Shapes>
    <GeometryShape Id="d399e834-7cb4-48fa-8832-40d83a089ed0" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AttributeEntityView" Name="AttributeEntityView" DisplayName="Attribute Entity View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Attribute Entity View" FillColor="201, 166, 195" OutlineColor="Transparent" InitialWidth="1" InitialHeight="0.5" FillGradientMode="None" Geometry="RoundedRectangle">
      <ShapeHasDecorators Position="InnerTopCenter" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="nameDec" DisplayName="Name Dec" DefaultText="nameDec" FontStyle="Bold" FontSize="9" />
      </ShapeHasDecorators>
      <ShapeHasDecorators Position="InnerBottomCenter" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="dataTypeDec" DisplayName="Data Type Dec" DefaultText="dataTypeDec" />
      </ShapeHasDecorators>
    </GeometryShape>
    <GeometryShape Id="078063fc-6239-4b4b-a0ad-ba61afef6ad2" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.RelationView" Name="RelationView" DisplayName="Relation View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Relation View" FillColor="255, 209, 102" OutlineColor="Transparent" InitialWidth="1.3" InitialHeight="0.8" FillGradientMode="None" Geometry="Circle">
      <ShapeHasDecorators Position="Center" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="nameDec" DisplayName="Name Dec" DefaultText="nameDec" FontStyle="Bold" FontSize="12" />
      </ShapeHasDecorators>
    </GeometryShape>
    <GeometryShape Id="4a0a194f-325a-4b6e-96d5-e5747e152026" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AttributeKeyView" Name="AttributeKeyView" DisplayName="Attribute Key View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Attribute Key View" TextColor="White" FillColor="110, 91, 107" OutlineColor="255, 42, 173" InitialWidth="1" InitialHeight="0.5" FillGradientMode="None" Geometry="RoundedRectangle">
      <ShapeHasDecorators Position="InnerTopCenter" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="nameDec" DisplayName="Name Dec" DefaultText="nameDec" FontStyle="Bold, Underline" FontSize="9" />
      </ShapeHasDecorators>
      <ShapeHasDecorators Position="InnerBottomCenter" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="dataTypeDec" DisplayName="Data Type Dec" DefaultText="dataTypeDec" />
      </ShapeHasDecorators>
    </GeometryShape>
    <GeometryShape Id="de035729-10f1-4793-b8f0-947c7b5e5936" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.AttributeRelationView" Name="AttributeRelationView" DisplayName="Attribute Relation View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Attribute Relation View" FillColor="240, 217, 236" OutlineColor="Transparent" InitialWidth="1" InitialHeight="0.5" FillGradientMode="None" Geometry="Ellipse">
      <ShapeHasDecorators Position="InnerTopCenter" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="nameDec" DisplayName="Name Dec" DefaultText="nameDec" FontStyle="Bold" FontSize="9" />
      </ShapeHasDecorators>
      <ShapeHasDecorators Position="InnerBottomCenter" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="dataTypeDec" DisplayName="Data Type Dec" DefaultText="dataTypeDec" />
      </ShapeHasDecorators>
    </GeometryShape>
    <GeometryShape Id="4d1a82a0-e51d-4fd1-8700-0224eb40a5ba" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PortalStyleView" Name="PortalStyleView" DisplayName="Portal Style View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Portal Style View" FillColor="222, 120, 100" OutlineColor="240, 201, 193" InitialHeight="1" Geometry="Rectangle">
      <ShapeHasDecorators Position="Center" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="LabelDecorator" DisplayName="Label Decorator" DefaultText="PORTAL STYLE CONFIG" FontStyle="Bold, Underline" FontSize="10" />
      </ShapeHasDecorators>
    </GeometryShape>
    <GeometryShape Id="0fec894a-4e88-4baa-a179-c23ad1139b5f" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.PageStyleView" Name="PageStyleView" DisplayName="Page Style View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Page Style View" FillColor="222, 120, 100" OutlineColor="240, 201, 193" InitialWidth="0.5" InitialHeight="0.5" Geometry="Rectangle">
      <ShapeHasDecorators Position="Center" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="LabelDecorator" DisplayName="Label Decorator" DefaultText="PAGE STYLE CONFIG" FontStyle="Bold" />
      </ShapeHasDecorators>
    </GeometryShape>
    <GeometryShape Id="0d9460b5-98ac-42e7-9521-83ee28c0ac10" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.FieldStyleView" Name="FieldStyleView" DisplayName="Field Style View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Field Style View" FillColor="222, 120, 100" OutlineColor="240, 201, 193" InitialHeight="1" FillGradientMode="None" Geometry="Rectangle">
      <ShapeHasDecorators Position="InnerTopLeft" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="LabelDecorator" DisplayName="Label Decorator" DefaultText="FIELD STYLE CONFIG" FontStyle="Bold" />
      </ShapeHasDecorators>
    </GeometryShape>
    <GeometryShape Id="ff5555a1-9e43-487a-bfb9-649b15c097f7" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.WeakEntityView" Name="WeakEntityView" DisplayName="Weak Entity View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Weak Entity View" FillColor="158, 192, 152" OutlineColor="92, 116, 87" InitialWidth="2" InitialHeight="1.5" FillGradientMode="None" Geometry="Rectangle">
      <ShapeHasDecorators Position="Center" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="nameDec" DisplayName="Name Dec" DefaultText="Entity" FontStyle="Bold" FontSize="12" />
      </ShapeHasDecorators>
    </GeometryShape>
    <GeometryShape Id="a27c1074-9399-4733-bd83-8df051d31248" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.StrongEntityView" Name="StrongEntityView" DisplayName="Strong Entity View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Strong Entity View" TextColor="White" FillColor="92, 116, 87" OutlineColor="Transparent" InitialWidth="2" InitialHeight="1.5" FillGradientMode="None" Geometry="Rectangle">
      <ShapeHasDecorators Position="Center" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="nameDec" DisplayName="Name Dec" DefaultText="Entity" FontStyle="Bold" FontSize="12" />
      </ShapeHasDecorators>
    </GeometryShape>
    <GeometryShape Id="ceac5dcf-abd1-4c68-b8c4-ff39762f5d74" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.DomainConstrainView" Name="DomainConstrainView" DisplayName="Domain Constrain View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Domain Constrain View" FillColor="Red" InitialWidth="0.05" InitialHeight="0.05" FillGradientMode="None" Geometry="Circle" />
    <GeometryShape Id="2e076118-a23c-4ae2-8fb1-efeed1688b06" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.WeakRelationView" Name="WeakRelationView" DisplayName="Weak Relation View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Weak Relation View" FillColor="245, 224, 177" OutlineColor="214, 184, 90" InitialWidth="1.3" InitialHeight="0.8" FillGradientMode="None" Geometry="Circle">
      <ShapeHasDecorators Position="Center" HorizontalOffset="0" VerticalOffset="0">
        <TextDecorator Name="nameDec" DisplayName="Name Dec" DefaultText="nameDec" FontStyle="Bold" FontSize="12" />
      </ShapeHasDecorators>
    </GeometryShape>
  </Shapes>
  <Connectors>
    <Connector Id="3b74610b-f413-474e-88e6-c0c60eda6f3e" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.LinkAt_EnView" Name="LinkAt_EnView" DisplayName="Link At_ En View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Link At_ En View" Thickness="0.01" />
    <Connector Id="3f9ff225-5154-4d8d-9633-e363a34b0431" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.LinkLeft_Re_EnView" Name="LinkLeft_Re_EnView" DisplayName="Link Left_ Re_ En View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Link Left_ Re_ En View">
      <ConnectorHasDecorators Position="TargetTop" OffsetFromShape="0" OffsetFromLine="0">
        <TextDecorator Name="cardinalityDec" DisplayName="Cardinality Dec" DefaultText="cardinalityDec" />
      </ConnectorHasDecorators>
      <ConnectorHasDecorators Position="TargetBottom" OffsetFromShape="0" OffsetFromLine="0">
        <TextDecorator Name="roleDec" DisplayName="Role Dec" DefaultText="roleDec" />
      </ConnectorHasDecorators>
    </Connector>
    <Connector Id="4673723f-131f-49b6-9708-c5d6ffdaee4f" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.LinkKey_EnView" Name="LinkKey_EnView" DisplayName="Link Key_ En View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Link Key_ En View" />
    <Connector Id="cb73749c-f6ad-4d43-a3db-66517d656074" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.LinkAt_ReView" Name="LinkAt_ReView" DisplayName="Link At_ Re View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Link At_ Re View" Thickness="0.01" />
    <Connector Id="5de59859-990a-4e72-941a-c9807aa007f7" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.LinkRight_Re_EnView" Name="LinkRight_Re_EnView" DisplayName="Link Right_ Re_ En View" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FixedTooltipText="Link Right_ Re_ En View">
      <ConnectorHasDecorators Position="TargetTop" OffsetFromShape="0" OffsetFromLine="0">
        <TextDecorator Name="cardinalityDec" DisplayName="Cardinality Dec" DefaultText="cardinalityDec" />
      </ConnectorHasDecorators>
      <ConnectorHasDecorators Position="TargetBottom" OffsetFromShape="0" OffsetFromLine="0">
        <TextDecorator Name="roleDec" DisplayName="Role Dec" DefaultText="roleDec" />
      </ConnectorHasDecorators>
    </Connector>
  </Connectors>
  <XmlSerializationBehavior Name="EARSRCNRRDERAWebBDSerializationBehavior" Namespace="UPM_IPS.EARSRCNRRDERAWebBD">
    <ClassData>
      <XmlClassData TypeName="CanvasDERAWebBD" MonikerAttributeName="" SerializeId="true" MonikerElementName="canvasDERAWebBDMoniker" ElementName="canvasDERAWebBD" MonikerTypeName="CanvasDERAWebBDMoniker">
        <DomainClassMoniker Name="CanvasDERAWebBD" />
        <ElementData>
          <XmlPropertyData XmlName="solutionDERAWebBD">
            <DomainPropertyMoniker Name="CanvasDERAWebBD/solutionDERAWebBD" />
          </XmlPropertyData>
          <XmlRelationshipData UseFullForm="true" RoleElementName="entities">
            <DomainRelationshipMoniker Name="CanvasDERAWebBDHasEntities" />
          </XmlRelationshipData>
          <XmlRelationshipData UseFullForm="true" RoleElementName="relations">
            <DomainRelationshipMoniker Name="CanvasDERAWebBDHasRelations" />
          </XmlRelationshipData>
          <XmlRelationshipData UseFullForm="true" RoleElementName="portalStyle">
            <DomainRelationshipMoniker Name="CanvasDERAWebBDHasPortalStyle" />
          </XmlRelationshipData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="EARSRCNRRDERAWebBDDiagram" MonikerAttributeName="" SerializeId="true" MonikerElementName="eARSRCNRRDERAWebBDDiagramMoniker" ElementName="eARSRCNRRDERAWebBDDiagram" MonikerTypeName="EARSRCNRRDERAWebBDDiagramMoniker">
        <DiagramMoniker Name="EARSRCNRRDERAWebBDDiagram" />
      </XmlClassData>
      <XmlClassData TypeName="Entity" MonikerAttributeName="" SerializeId="true" MonikerElementName="entityMoniker" ElementName="entity" MonikerTypeName="EntityMoniker">
        <DomainClassMoniker Name="Entity" />
        <ElementData>
          <XmlPropertyData XmlName="name">
            <DomainPropertyMoniker Name="Entity/Name" />
          </XmlPropertyData>
          <XmlRelationshipData UseFullForm="true" RoleElementName="pageStyle">
            <DomainRelationshipMoniker Name="EntityHasPageStyle" />
          </XmlRelationshipData>
          <XmlRelationshipData UseFullForm="true" RoleElementName="attributeEntity">
            <DomainRelationshipMoniker Name="EntityHasAttributeEntity" />
          </XmlRelationshipData>
          <XmlRelationshipData UseFullForm="true" RoleElementName="attributeKey">
            <DomainRelationshipMoniker Name="EntityHasAttributeKey" />
          </XmlRelationshipData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="CanvasDERAWebBDHasEntities" MonikerAttributeName="" SerializeId="true" MonikerElementName="canvasDERAWebBDHasEntitiesMoniker" ElementName="canvasDERAWebBDHasEntities" MonikerTypeName="CanvasDERAWebBDHasEntitiesMoniker">
        <DomainRelationshipMoniker Name="CanvasDERAWebBDHasEntities" />
      </XmlClassData>
      <XmlClassData TypeName="AttributeEntityView" MonikerAttributeName="" SerializeId="true" MonikerElementName="attributeEntityViewMoniker" ElementName="attributeEntityView" MonikerTypeName="AttributeEntityViewMoniker">
        <GeometryShapeMoniker Name="AttributeEntityView" />
      </XmlClassData>
      <XmlClassData TypeName="LinkAt_EnView" MonikerAttributeName="" SerializeId="true" MonikerElementName="linkAt_EnViewMoniker" ElementName="linkAt_EnView" MonikerTypeName="LinkAt_EnViewMoniker">
        <ConnectorMoniker Name="LinkAt_EnView" />
      </XmlClassData>
      <XmlClassData TypeName="Attribute" MonikerAttributeName="" SerializeId="true" MonikerElementName="attributeMoniker" ElementName="attribute" MonikerTypeName="AttributeMoniker">
        <DomainClassMoniker Name="Attribute" />
        <ElementData>
          <XmlPropertyData XmlName="name">
            <DomainPropertyMoniker Name="Attribute/Name" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="dataType">
            <DomainPropertyMoniker Name="Attribute/DataType" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="isNullable">
            <DomainPropertyMoniker Name="Attribute/IsNullable" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="allowDuplicates">
            <DomainPropertyMoniker Name="Attribute/AllowDuplicates" />
          </XmlPropertyData>
          <XmlRelationshipData UseFullForm="true" RoleElementName="domainConstraint">
            <DomainRelationshipMoniker Name="AttributeHasDomainConstraint" />
          </XmlRelationshipData>
          <XmlRelationshipData UseFullForm="true" RoleElementName="fieldStyle">
            <DomainRelationshipMoniker Name="AttributeHasFieldStyle" />
          </XmlRelationshipData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="AttributeEntity" MonikerAttributeName="" SerializeId="true" MonikerElementName="attributeEntityMoniker" ElementName="attributeEntity" MonikerTypeName="AttributeEntityMoniker">
        <DomainClassMoniker Name="AttributeEntity" />
      </XmlClassData>
      <XmlClassData TypeName="Relation" MonikerAttributeName="" SerializeId="true" MonikerElementName="relationMoniker" ElementName="relation" MonikerTypeName="RelationMoniker">
        <DomainClassMoniker Name="Relation" />
        <ElementData>
          <XmlPropertyData XmlName="name">
            <DomainPropertyMoniker Name="Relation/Name" />
          </XmlPropertyData>
          <XmlRelationshipData UseFullForm="true" RoleElementName="left_Entities">
            <DomainRelationshipMoniker Name="Left_Re_En" />
          </XmlRelationshipData>
          <XmlRelationshipData UseFullForm="true" RoleElementName="right_Entities">
            <DomainRelationshipMoniker Name="Right_Re_En" />
          </XmlRelationshipData>
          <XmlRelationshipData UseFullForm="true" RoleElementName="attributeRelation">
            <DomainRelationshipMoniker Name="RelationHasAttributeRelation" />
          </XmlRelationshipData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="CanvasDERAWebBDHasRelations" MonikerAttributeName="" SerializeId="true" MonikerElementName="canvasDERAWebBDHasRelationsMoniker" ElementName="canvasDERAWebBDHasRelations" MonikerTypeName="CanvasDERAWebBDHasRelationsMoniker">
        <DomainRelationshipMoniker Name="CanvasDERAWebBDHasRelations" />
      </XmlClassData>
      <XmlClassData TypeName="Left_Re_En" MonikerAttributeName="" SerializeId="true" MonikerElementName="left_Re_EnMoniker" ElementName="left_Re_En" MonikerTypeName="Left_Re_EnMoniker">
        <DomainRelationshipMoniker Name="Left_Re_En" />
        <ElementData>
          <XmlPropertyData XmlName="left_Cardinality">
            <DomainPropertyMoniker Name="Left_Re_En/Left_Cardinality" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="left_Role">
            <DomainPropertyMoniker Name="Left_Re_En/Left_Role" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="left_CardinalityCalc" Representation="Ignore">
            <DomainPropertyMoniker Name="Left_Re_En/Left_CardinalityCalc" />
          </XmlPropertyData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="RelationView" MonikerAttributeName="" SerializeId="true" MonikerElementName="relationViewMoniker" ElementName="relationView" MonikerTypeName="RelationViewMoniker">
        <GeometryShapeMoniker Name="RelationView" />
      </XmlClassData>
      <XmlClassData TypeName="LinkLeft_Re_EnView" MonikerAttributeName="" SerializeId="true" MonikerElementName="linkLeft_Re_EnViewMoniker" ElementName="linkLeft_Re_EnView" MonikerTypeName="LinkLeft_Re_EnViewMoniker">
        <ConnectorMoniker Name="LinkLeft_Re_EnView" />
      </XmlClassData>
      <XmlClassData TypeName="AttributeKey" MonikerAttributeName="" SerializeId="true" MonikerElementName="attributeKeyMoniker" ElementName="attributeKey" MonikerTypeName="AttributeKeyMoniker">
        <DomainClassMoniker Name="AttributeKey" />
      </XmlClassData>
      <XmlClassData TypeName="AttributeKeyView" MonikerAttributeName="" SerializeId="true" MonikerElementName="attributeKeyViewMoniker" ElementName="attributeKeyView" MonikerTypeName="AttributeKeyViewMoniker">
        <GeometryShapeMoniker Name="AttributeKeyView" />
      </XmlClassData>
      <XmlClassData TypeName="LinkKey_EnView" MonikerAttributeName="" SerializeId="true" MonikerElementName="linkKey_EnViewMoniker" ElementName="linkKey_EnView" MonikerTypeName="LinkKey_EnViewMoniker">
        <ConnectorMoniker Name="LinkKey_EnView" />
      </XmlClassData>
      <XmlClassData TypeName="AttributeRelation" MonikerAttributeName="" SerializeId="true" MonikerElementName="attributeRelationMoniker" ElementName="attributeRelation" MonikerTypeName="AttributeRelationMoniker">
        <DomainClassMoniker Name="AttributeRelation" />
      </XmlClassData>
      <XmlClassData TypeName="AttributeRelationView" MonikerAttributeName="" SerializeId="true" MonikerElementName="attributeRelationViewMoniker" ElementName="attributeRelationView" MonikerTypeName="AttributeRelationViewMoniker">
        <GeometryShapeMoniker Name="AttributeRelationView" />
      </XmlClassData>
      <XmlClassData TypeName="LinkAt_ReView" MonikerAttributeName="" SerializeId="true" MonikerElementName="linkAt_ReViewMoniker" ElementName="linkAt_ReView" MonikerTypeName="LinkAt_ReViewMoniker">
        <ConnectorMoniker Name="LinkAt_ReView" />
      </XmlClassData>
      <XmlClassData TypeName="Right_Re_En" MonikerAttributeName="" SerializeId="true" MonikerElementName="right_Re_EnMoniker" ElementName="right_Re_En" MonikerTypeName="Right_Re_EnMoniker">
        <DomainRelationshipMoniker Name="Right_Re_En" />
        <ElementData>
          <XmlPropertyData XmlName="right_Cardinality">
            <DomainPropertyMoniker Name="Right_Re_En/Right_Cardinality" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="right_Role">
            <DomainPropertyMoniker Name="Right_Re_En/Right_Role" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="right_CardinalityCalc" Representation="Ignore">
            <DomainPropertyMoniker Name="Right_Re_En/Right_CardinalityCalc" />
          </XmlPropertyData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="LinkRight_Re_EnView" MonikerAttributeName="" SerializeId="true" MonikerElementName="linkRight_Re_EnViewMoniker" ElementName="linkRight_Re_EnView" MonikerTypeName="LinkRight_Re_EnViewMoniker">
        <ConnectorMoniker Name="LinkRight_Re_EnView" />
      </XmlClassData>
      <XmlClassData TypeName="DomainConstraint" MonikerAttributeName="" SerializeId="true" MonikerElementName="domainConstraintMoniker" ElementName="domainConstraint" MonikerTypeName="DomainConstraintMoniker">
        <DomainClassMoniker Name="DomainConstraint" />
      </XmlClassData>
      <XmlClassData TypeName="RangeConstraint" MonikerAttributeName="" SerializeId="true" MonikerElementName="rangeConstraintMoniker" ElementName="rangeConstraint" MonikerTypeName="RangeConstraintMoniker">
        <DomainClassMoniker Name="RangeConstraint" />
        <ElementData>
          <XmlPropertyData XmlName="minValue">
            <DomainPropertyMoniker Name="RangeConstraint/MinValue" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="maxValue">
            <DomainPropertyMoniker Name="RangeConstraint/MaxValue" />
          </XmlPropertyData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="EnumConstraint" MonikerAttributeName="" SerializeId="true" MonikerElementName="enumConstraintMoniker" ElementName="enumConstraint" MonikerTypeName="EnumConstraintMoniker">
        <DomainClassMoniker Name="EnumConstraint" />
        <ElementData>
          <XmlPropertyData XmlName="valuesList">
            <DomainPropertyMoniker Name="EnumConstraint/ValuesList" />
          </XmlPropertyData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="DateConstraint" MonikerAttributeName="" SerializeId="true" MonikerElementName="dateConstraintMoniker" ElementName="dateConstraint" MonikerTypeName="DateConstraintMoniker">
        <DomainClassMoniker Name="DateConstraint" />
        <ElementData>
          <XmlPropertyData XmlName="minDate">
            <DomainPropertyMoniker Name="DateConstraint/MinDate" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="maxDate">
            <DomainPropertyMoniker Name="DateConstraint/MaxDate" />
          </XmlPropertyData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="AttributeHasDomainConstraint" MonikerAttributeName="" SerializeId="true" MonikerElementName="attributeHasDomainConstraintMoniker" ElementName="attributeHasDomainConstraint" MonikerTypeName="AttributeHasDomainConstraintMoniker">
        <DomainRelationshipMoniker Name="AttributeHasDomainConstraint" />
      </XmlClassData>
      <XmlClassData TypeName="PortalStyle" MonikerAttributeName="" SerializeId="true" MonikerElementName="portalStyleMoniker" ElementName="portalStyle" MonikerTypeName="PortalStyleMoniker">
        <DomainClassMoniker Name="PortalStyle" />
        <ElementData>
          <XmlPropertyData XmlName="backgroundColor">
            <DomainPropertyMoniker Name="PortalStyle/BackgroundColor" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="titleText">
            <DomainPropertyMoniker Name="PortalStyle/TitleText" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="titleColor">
            <DomainPropertyMoniker Name="PortalStyle/TitleColor" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="titleSize">
            <DomainPropertyMoniker Name="PortalStyle/TitleSize" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="titleFont">
            <DomainPropertyMoniker Name="PortalStyle/TitleFont" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="titleAlignment">
            <DomainPropertyMoniker Name="PortalStyle/TitleAlignment" />
          </XmlPropertyData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="CanvasDERAWebBDHasPortalStyle" MonikerAttributeName="" SerializeId="true" MonikerElementName="canvasDERAWebBDHasPortalStyleMoniker" ElementName="canvasDERAWebBDHasPortalStyle" MonikerTypeName="CanvasDERAWebBDHasPortalStyleMoniker">
        <DomainRelationshipMoniker Name="CanvasDERAWebBDHasPortalStyle" />
      </XmlClassData>
      <XmlClassData TypeName="PortalStyleView" MonikerAttributeName="" SerializeId="true" MonikerElementName="portalStyleViewMoniker" ElementName="portalStyleView" MonikerTypeName="PortalStyleViewMoniker">
        <GeometryShapeMoniker Name="PortalStyleView" />
      </XmlClassData>
      <XmlClassData TypeName="PageStyle" MonikerAttributeName="" SerializeId="true" MonikerElementName="pageStyleMoniker" ElementName="pageStyle" MonikerTypeName="PageStyleMoniker">
        <DomainClassMoniker Name="PageStyle" />
        <ElementData>
          <XmlPropertyData XmlName="titleColor">
            <DomainPropertyMoniker Name="PageStyle/TitleColor" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="titleSize">
            <DomainPropertyMoniker Name="PageStyle/TitleSize" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="titleFont">
            <DomainPropertyMoniker Name="PageStyle/TitleFont" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="titleAlignment">
            <DomainPropertyMoniker Name="PageStyle/TitleAlignment" />
          </XmlPropertyData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="EntityHasPageStyle" MonikerAttributeName="" SerializeId="true" MonikerElementName="entityHasPageStyleMoniker" ElementName="entityHasPageStyle" MonikerTypeName="EntityHasPageStyleMoniker">
        <DomainRelationshipMoniker Name="EntityHasPageStyle" />
      </XmlClassData>
      <XmlClassData TypeName="PageStyleView" MonikerAttributeName="" SerializeId="true" MonikerElementName="pageStyleViewMoniker" ElementName="pageStyleView" MonikerTypeName="PageStyleViewMoniker">
        <GeometryShapeMoniker Name="PageStyleView" />
      </XmlClassData>
      <XmlClassData TypeName="FieldStyle" MonikerAttributeName="" SerializeId="true" MonikerElementName="fieldStyleMoniker" ElementName="fieldStyle" MonikerTypeName="FieldStyleMoniker">
        <DomainClassMoniker Name="FieldStyle" />
        <ElementData>
          <XmlPropertyData XmlName="labelColor">
            <DomainPropertyMoniker Name="FieldStyle/LabelColor" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="labelSize">
            <DomainPropertyMoniker Name="FieldStyle/LabelSize" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="labelFont">
            <DomainPropertyMoniker Name="FieldStyle/LabelFont" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="labelAlignment">
            <DomainPropertyMoniker Name="FieldStyle/LabelAlignment" />
          </XmlPropertyData>
          <XmlPropertyData XmlName="inputFormat">
            <DomainPropertyMoniker Name="FieldStyle/InputFormat" />
          </XmlPropertyData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="AttributeHasFieldStyle" MonikerAttributeName="" SerializeId="true" MonikerElementName="attributeHasFieldStyleMoniker" ElementName="attributeHasFieldStyle" MonikerTypeName="AttributeHasFieldStyleMoniker">
        <DomainRelationshipMoniker Name="AttributeHasFieldStyle" />
      </XmlClassData>
      <XmlClassData TypeName="FieldStyleView" MonikerAttributeName="" SerializeId="true" MonikerElementName="fieldStyleViewMoniker" ElementName="fieldStyleView" MonikerTypeName="FieldStyleViewMoniker">
        <GeometryShapeMoniker Name="FieldStyleView" />
      </XmlClassData>
      <XmlClassData TypeName="WeakEntityView" MonikerAttributeName="" SerializeId="true" MonikerElementName="weakEntityViewMoniker" ElementName="weakEntityView" MonikerTypeName="WeakEntityViewMoniker">
        <GeometryShapeMoniker Name="WeakEntityView" />
      </XmlClassData>
      <XmlClassData TypeName="StrongEntityView" MonikerAttributeName="" SerializeId="true" MonikerElementName="strongEntityViewMoniker" ElementName="strongEntityView" MonikerTypeName="StrongEntityViewMoniker">
        <GeometryShapeMoniker Name="StrongEntityView" />
      </XmlClassData>
      <XmlClassData TypeName="WeakEntity" MonikerAttributeName="" SerializeId="true" MonikerElementName="weakEntityMoniker" ElementName="weakEntity" MonikerTypeName="WeakEntityMoniker">
        <DomainClassMoniker Name="WeakEntity" />
      </XmlClassData>
      <XmlClassData TypeName="StrongEntity" MonikerAttributeName="" SerializeId="true" MonikerElementName="strongEntityMoniker" ElementName="strongEntity" MonikerTypeName="StrongEntityMoniker">
        <DomainClassMoniker Name="StrongEntity" />
      </XmlClassData>
      <XmlClassData TypeName="EntityHasAttributeEntity" MonikerAttributeName="" SerializeId="true" MonikerElementName="entityHasAttributeEntityMoniker" ElementName="entityHasAttributeEntity" MonikerTypeName="EntityHasAttributeEntityMoniker">
        <DomainRelationshipMoniker Name="EntityHasAttributeEntity" />
      </XmlClassData>
      <XmlClassData TypeName="RelationHasAttributeRelation" MonikerAttributeName="" SerializeId="true" MonikerElementName="relationHasAttributeRelationMoniker" ElementName="relationHasAttributeRelation" MonikerTypeName="RelationHasAttributeRelationMoniker">
        <DomainRelationshipMoniker Name="RelationHasAttributeRelation" />
      </XmlClassData>
      <XmlClassData TypeName="DomainConstrainView" MonikerAttributeName="" SerializeId="true" MonikerElementName="domainConstrainViewMoniker" ElementName="domainConstrainView" MonikerTypeName="DomainConstrainViewMoniker">
        <GeometryShapeMoniker Name="DomainConstrainView" />
      </XmlClassData>
      <XmlClassData TypeName="WeakRelation" MonikerAttributeName="" SerializeId="true" MonikerElementName="weakRelationMoniker" ElementName="weakRelation" MonikerTypeName="WeakRelationMoniker">
        <DomainClassMoniker Name="WeakRelation" />
      </XmlClassData>
      <XmlClassData TypeName="WeakRelationView" MonikerAttributeName="" SerializeId="true" MonikerElementName="weakRelationViewMoniker" ElementName="weakRelationView" MonikerTypeName="WeakRelationViewMoniker">
        <GeometryShapeMoniker Name="WeakRelationView" />
      </XmlClassData>
      <XmlClassData TypeName="LenghtConstraint" MonikerAttributeName="" SerializeId="true" MonikerElementName="lenghtConstraintMoniker" ElementName="lenghtConstraint" MonikerTypeName="LenghtConstraintMoniker">
        <DomainClassMoniker Name="LenghtConstraint" />
        <ElementData>
          <XmlPropertyData XmlName="lenght">
            <DomainPropertyMoniker Name="LenghtConstraint/Lenght" />
          </XmlPropertyData>
        </ElementData>
      </XmlClassData>
      <XmlClassData TypeName="EntityHasAttributeKey" MonikerAttributeName="" SerializeId="true" MonikerElementName="entityHasAttributeKeyMoniker" ElementName="entityHasAttributeKey" MonikerTypeName="EntityHasAttributeKeyMoniker">
        <DomainRelationshipMoniker Name="EntityHasAttributeKey" />
      </XmlClassData>
    </ClassData>
  </XmlSerializationBehavior>
  <ExplorerBehavior Name="EARSRCNRRDERAWebBDExplorer" />
  <ConnectionBuilders>
    <ConnectionBuilder Name="Left_Re_EnBuilder">
      <LinkConnectDirective>
        <DomainRelationshipMoniker Name="Left_Re_En" />
        <SourceDirectives>
          <RolePlayerConnectDirective>
            <AcceptingClass>
              <DomainClassMoniker Name="Relation" />
            </AcceptingClass>
          </RolePlayerConnectDirective>
        </SourceDirectives>
        <TargetDirectives>
          <RolePlayerConnectDirective>
            <AcceptingClass>
              <DomainClassMoniker Name="Entity" />
            </AcceptingClass>
          </RolePlayerConnectDirective>
        </TargetDirectives>
      </LinkConnectDirective>
    </ConnectionBuilder>
    <ConnectionBuilder Name="Right_Re_EnBuilder">
      <LinkConnectDirective>
        <DomainRelationshipMoniker Name="Right_Re_En" />
        <SourceDirectives>
          <RolePlayerConnectDirective>
            <AcceptingClass>
              <DomainClassMoniker Name="Relation" />
            </AcceptingClass>
          </RolePlayerConnectDirective>
        </SourceDirectives>
        <TargetDirectives>
          <RolePlayerConnectDirective>
            <AcceptingClass>
              <DomainClassMoniker Name="Entity" />
            </AcceptingClass>
          </RolePlayerConnectDirective>
        </TargetDirectives>
      </LinkConnectDirective>
    </ConnectionBuilder>
  </ConnectionBuilders>
  <Diagram Id="98e14459-a618-42f5-9848-c32ef79299e2" Description="Description for UPM_IPS.EARSRCNRRDERAWebBD.EARSRCNRRDERAWebBDDiagram" Name="EARSRCNRRDERAWebBDDiagram" DisplayName="Minimal Language Diagram" Namespace="UPM_IPS.EARSRCNRRDERAWebBD" FillColor="194, 232, 249" TextColor="RoyalBlue">
    <Class>
      <DomainClassMoniker Name="CanvasDERAWebBD" />
    </Class>
    <ShapeMaps>
      <ShapeMap>
        <DomainClassMoniker Name="AttributeEntity" />
        <ParentElementPath>
          <DomainPath>EntityHasAttributeEntity.Entity/!Entity/CanvasDERAWebBDHasEntities.CanvasDERAWebBD/!CanvasDERAWebBD</DomainPath>
        </ParentElementPath>
        <DecoratorMap>
          <TextDecoratorMoniker Name="AttributeEntityView/nameDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Attribute/Name" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <DecoratorMap>
          <TextDecoratorMoniker Name="AttributeEntityView/dataTypeDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Attribute/DataType" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <GeometryShapeMoniker Name="AttributeEntityView" />
      </ShapeMap>
      <ShapeMap>
        <DomainClassMoniker Name="Relation" />
        <ParentElementPath>
          <DomainPath>CanvasDERAWebBDHasRelations.CanvasDERAWebBD/!CanvasDERAWebBD</DomainPath>
        </ParentElementPath>
        <DecoratorMap>
          <TextDecoratorMoniker Name="RelationView/nameDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Relation/Name" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <GeometryShapeMoniker Name="RelationView" />
      </ShapeMap>
      <ShapeMap>
        <DomainClassMoniker Name="AttributeKey" />
        <ParentElementPath>
          <DomainPath>EntityHasAttributeKey.Entity/!Entity/CanvasDERAWebBDHasEntities.CanvasDERAWebBD/!CanvasDERAWebBD</DomainPath>
        </ParentElementPath>
        <DecoratorMap>
          <TextDecoratorMoniker Name="AttributeKeyView/nameDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Attribute/Name" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <DecoratorMap>
          <TextDecoratorMoniker Name="AttributeKeyView/dataTypeDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Attribute/DataType" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <GeometryShapeMoniker Name="AttributeKeyView" />
      </ShapeMap>
      <ShapeMap>
        <DomainClassMoniker Name="AttributeRelation" />
        <ParentElementPath>
          <DomainPath>RelationHasAttributeRelation.Relation/!Relation/CanvasDERAWebBDHasRelations.CanvasDERAWebBD/!CanvasDERAWebBD</DomainPath>
        </ParentElementPath>
        <DecoratorMap>
          <TextDecoratorMoniker Name="AttributeRelationView/nameDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Attribute/Name" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <DecoratorMap>
          <TextDecoratorMoniker Name="AttributeRelationView/dataTypeDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Attribute/DataType" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <GeometryShapeMoniker Name="AttributeRelationView" />
      </ShapeMap>
      <ShapeMap>
        <DomainClassMoniker Name="PortalStyle" />
        <ParentElementPath>
          <DomainPath>CanvasDERAWebBDHasPortalStyle.CanvasDERAWebBD/!CanvasDERAWebBD</DomainPath>
        </ParentElementPath>
        <GeometryShapeMoniker Name="PortalStyleView" />
      </ShapeMap>
      <ShapeMap HasCustomParentElement="true">
        <DomainClassMoniker Name="PageStyle" />
        <ParentElementPath>
          <DomainPath>EntityHasPageStyle.Entity/!Entity/CanvasDERAWebBDHasEntities.CanvasDERAWebBD/!CanvasDERAWebBD</DomainPath>
        </ParentElementPath>
        <GeometryShapeMoniker Name="PageStyleView" />
      </ShapeMap>
      <ShapeMap HasCustomParentElement="true">
        <DomainClassMoniker Name="FieldStyle" />
        <ParentElementPath>
          <DomainPath>AttributeHasFieldStyle.Attribute/!Attribute</DomainPath>
        </ParentElementPath>
        <GeometryShapeMoniker Name="FieldStyleView" />
      </ShapeMap>
      <ShapeMap>
        <DomainClassMoniker Name="WeakEntity" />
        <ParentElementPath>
          <DomainPath>CanvasDERAWebBDHasEntities.CanvasDERAWebBD/!CanvasDERAWebBD</DomainPath>
        </ParentElementPath>
        <DecoratorMap>
          <TextDecoratorMoniker Name="WeakEntityView/nameDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Entity/Name" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <GeometryShapeMoniker Name="WeakEntityView" />
      </ShapeMap>
      <ShapeMap>
        <DomainClassMoniker Name="StrongEntity" />
        <ParentElementPath>
          <DomainPath>CanvasDERAWebBDHasEntities.CanvasDERAWebBD/!CanvasDERAWebBD</DomainPath>
        </ParentElementPath>
        <DecoratorMap>
          <TextDecoratorMoniker Name="StrongEntityView/nameDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Entity/Name" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <DecoratorMap>
          <TextDecoratorMoniker Name="WeakEntityView/nameDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Entity/Name" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <GeometryShapeMoniker Name="StrongEntityView" />
      </ShapeMap>
      <ShapeMap HasCustomParentElement="true">
        <DomainClassMoniker Name="DomainConstraint" />
        <GeometryShapeMoniker Name="DomainConstrainView" />
      </ShapeMap>
      <ShapeMap>
        <DomainClassMoniker Name="WeakRelation" />
        <ParentElementPath>
          <DomainPath>CanvasDERAWebBDHasRelations.CanvasDERAWebBD/!CanvasDERAWebBD</DomainPath>
        </ParentElementPath>
        <DecoratorMap>
          <TextDecoratorMoniker Name="WeakRelationView/nameDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Relation/Name" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <GeometryShapeMoniker Name="WeakRelationView" />
      </ShapeMap>
    </ShapeMaps>
    <ConnectorMaps>
      <ConnectorMap>
        <ConnectorMoniker Name="LinkLeft_Re_EnView" />
        <DomainRelationshipMoniker Name="Left_Re_En" />
        <DecoratorMap>
          <TextDecoratorMoniker Name="LinkLeft_Re_EnView/cardinalityDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Left_Re_En/Left_CardinalityCalc" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <DecoratorMap>
          <TextDecoratorMoniker Name="LinkLeft_Re_EnView/roleDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Left_Re_En/Left_Role" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
      </ConnectorMap>
      <ConnectorMap>
        <ConnectorMoniker Name="LinkRight_Re_EnView" />
        <DomainRelationshipMoniker Name="Right_Re_En" />
        <DecoratorMap>
          <TextDecoratorMoniker Name="LinkRight_Re_EnView/cardinalityDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Right_Re_En/Right_CardinalityCalc" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
        <DecoratorMap>
          <TextDecoratorMoniker Name="LinkRight_Re_EnView/roleDec" />
          <PropertyDisplayed>
            <PropertyPath>
              <DomainPropertyMoniker Name="Right_Re_En/Right_Role" />
            </PropertyPath>
          </PropertyDisplayed>
        </DecoratorMap>
      </ConnectorMap>
      <ConnectorMap>
        <ConnectorMoniker Name="LinkAt_ReView" />
        <DomainRelationshipMoniker Name="RelationHasAttributeRelation" />
      </ConnectorMap>
      <ConnectorMap>
        <ConnectorMoniker Name="LinkAt_EnView" />
        <DomainRelationshipMoniker Name="EntityHasAttributeEntity" />
      </ConnectorMap>
      <ConnectorMap>
        <ConnectorMoniker Name="LinkKey_EnView" />
        <DomainRelationshipMoniker Name="EntityHasAttributeKey" />
      </ConnectorMap>
    </ConnectorMaps>
  </Diagram>
  <Designer CopyPasteGeneration="CopyPasteOnly" FileExtension="EARSRCNRR_DSLDERAWebBD" EditorGuid="e89d6fac-0000-44c4-a7cc-9d1ed7e20bd9">
    <RootClass>
      <DomainClassMoniker Name="CanvasDERAWebBD" />
    </RootClass>
    <XmlSerializationDefinition CustomPostLoad="false">
      <XmlSerializationBehaviorMoniker Name="EARSRCNRRDERAWebBDSerializationBehavior" />
    </XmlSerializationDefinition>
    <ToolboxTab TabText="Attributes">
      <ElementTool Name="KeyAttr" ToolboxIcon="Resources\key.bmp" Caption="KeyAttr" Tooltip="Key Attr" HelpKeyword="KeyAttr">
        <DomainClassMoniker Name="AttributeKey" />
      </ElementTool>
      <ElementTool Name="EntityAtt" ToolboxIcon="Resources\atributo.bmp" Caption="EntityAtt" Tooltip="Entity Att" HelpKeyword="EntityAtt">
        <DomainClassMoniker Name="AttributeEntity" />
      </ElementTool>
      <ElementTool Name="RealtionAttr" ToolboxIcon="Resources\atributorelacion.bmp" Caption="RealtionAttr" Tooltip="Realtion Attr" HelpKeyword="RealtionAttr">
        <DomainClassMoniker Name="AttributeRelation" />
      </ElementTool>
    </ToolboxTab>
    <ToolboxTab TabText="Links">
      <ConnectionTool Name="Link_LeftRelation_EntityTool" ToolboxIcon="Resources\izquierda.bmp" Caption="Link_LeftRelation_EntityTool" Tooltip="Link_ Left Relation_ Entity Tool" HelpKeyword="Link_LeftRelation_EntityTool">
        <ConnectionBuilderMoniker Name="EARSRCNRRDERAWebBD/Left_Re_EnBuilder" />
      </ConnectionTool>
      <ConnectionTool Name="Link_RightRelation_EntityTool" ToolboxIcon="Resources\derecha.bmp" Caption="Link_RightRelation_EntityTool" Tooltip="Link_ Right Relation_ Entity Tool" HelpKeyword="Link_RightRelation_EntityTool">
        <ConnectionBuilderMoniker Name="EARSRCNRRDERAWebBD/Right_Re_EnBuilder" />
      </ConnectionTool>
    </ToolboxTab>
    <ToolboxTab TabText="Entities">
      <ElementTool Name="Weak" ToolboxIcon="Resources\weak.bmp" Caption="Weak" Tooltip="Weak" HelpKeyword="Weak">
        <DomainClassMoniker Name="WeakEntity" />
      </ElementTool>
      <ElementTool Name="StrongEntity" ToolboxIcon="Resources\strong.bmp" Caption="StrongEntity" Tooltip="Strong Entity" HelpKeyword="StrongEntity">
        <DomainClassMoniker Name="StrongEntity" />
      </ElementTool>
    </ToolboxTab>
    <ToolboxTab TabText="Relation">
      <ElementTool Name="Relation" ToolboxIcon="Resources\relation.bmp" Caption="Relation" Tooltip="Relation" HelpKeyword="Relation">
        <DomainClassMoniker Name="Relation" />
      </ElementTool>
      <ElementTool Name="WeakRelation" ToolboxIcon="Resources\relation.bmp" Caption="WeakRelation" Tooltip="Weak Relation" HelpKeyword="WeakRelation">
        <DomainClassMoniker Name="WeakRelation" />
      </ElementTool>
    </ToolboxTab>
    <ToolboxTab TabText="Graphic Styles">
      <ElementTool Name="PortalStyleTool" ToolboxIcon="Resources\portal.bmp" Caption="PortalStyleTool" Tooltip="Portal Style Tool" HelpKeyword="PortalStyleTool">
        <DomainClassMoniker Name="PortalStyle" />
      </ElementTool>
      <ElementTool Name="PageStyleTool" ToolboxIcon="Resources\page.bmp" Caption="PageStyleTool" Tooltip="Page Style Tool" HelpKeyword="PageStyleTool">
        <DomainClassMoniker Name="PageStyle" />
      </ElementTool>
      <ElementTool Name="FieldStyleTool" ToolboxIcon="Resources\field.bmp" Caption="FieldStyleTool" Tooltip="Field Style Tool" HelpKeyword="FieldStyleTool">
        <DomainClassMoniker Name="FieldStyle" />
      </ElementTool>
    </ToolboxTab>
    <ToolboxTab TabText="Domain Constraints">
      <ElementTool Name="RangeConstraintTool" ToolboxIcon="Resources\restriccion.bmp" Caption="RangeConstraintTool" Tooltip="Range Constraint Tool" HelpKeyword="RangeConstraintTool">
        <DomainClassMoniker Name="RangeConstraint" />
      </ElementTool>
      <ElementTool Name="EnumConstraintTool" ToolboxIcon="Resources\restriccion.bmp" Caption="EnumConstraintTool" Tooltip="Enum Constraint Tool" HelpKeyword="EnumConstraintTool">
        <DomainClassMoniker Name="EnumConstraint" />
      </ElementTool>
      <ElementTool Name="DateConstraintTool" ToolboxIcon="Resources\restriccion.bmp" Caption="DateConstraintTool" Tooltip="Date Constraint Tool" HelpKeyword="DateConstraintTool">
        <DomainClassMoniker Name="DateConstraint" />
      </ElementTool>
      <ElementTool Name="LenghtConstraintTool" ToolboxIcon="Resources\restriccion.bmp" Caption="LenghtConstraintTool" Tooltip="Lenght Constraint Tool" HelpKeyword="LenghtConstraintTool">
        <DomainClassMoniker Name="LenghtConstraint" />
      </ElementTool>
    </ToolboxTab>
    <Validation UsesMenu="false" UsesOpen="false" UsesSave="false" UsesLoad="false" />
    <DiagramMoniker Name="EARSRCNRRDERAWebBDDiagram" />
  </Designer>
  <Explorer ExplorerGuid="a4deee1d-5812-484d-943c-b45373903ff8" Title="EARSRCNRRDERAWebBD Explorer">
    <ExplorerBehaviorMoniker Name="EARSRCNRRDERAWebBD/EARSRCNRRDERAWebBDExplorer" />
  </Explorer>
</Dsl>