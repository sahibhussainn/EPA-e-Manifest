USE p2

-- EM_MANIFEST

CREATE TABLE EM_MANIFEST (
    MANIFEST_TRACKING_NUMBER       VARCHAR(50),
    UPDATED_DATE                   VARCHAR(8),
    SHIPPED_DATE                   VARCHAR(8),
    RECEIVED_DATE                  VARCHAR(8),
    STATUS                         VARCHAR(50),
    SUBMISSION_TYPE                VARCHAR(50),
    ORIGIN_TYPE                    VARCHAR(50),
    GENERATOR_ID                   VARCHAR(50),
    GENERATOR_NAME                 VARCHAR(255),
    GENERATOR_MAIL_STREET_NO       VARCHAR(50),
    GENERATOR_MAIL_STREET1         VARCHAR(255),
    GENERATOR_MAIL_STREET2         VARCHAR(255),
    GENERATOR_MAIL_CITY            VARCHAR(100),
    GENERATOR_MAIL_ZIP             VARCHAR(20),
    GENERATOR_MAIL_STATE           VARCHAR(10),
    GENERATOR_LOCATION_STREET_NO   VARCHAR(50),
    GENERATOR_LOCATION_STREET1     VARCHAR(255),
    GENERATOR_LOCATION_STREET2     VARCHAR(255),
    GENERATOR_LOCATION_CITY        VARCHAR(100),
    GENERATOR_LOCATION_ZIP         VARCHAR(20),
    GENERATOR_LOCATION_STATE       VARCHAR(10),
    GENERATOR_CONTACT_COMPANY_NAME VARCHAR(255),
    DES_FACILITY_ID                VARCHAR(50),
    DES_FACILITY_NAME              VARCHAR(255),
    DES_FAC_MAIL_STREET_NO         VARCHAR(50),
    DES_FAC_MAIL_STREET1           VARCHAR(255),
    DES_FAC_MAIL_STREET2           VARCHAR(255),
    DES_FAC_MAIL_CITY              VARCHAR(100),
    DES_FAC_MAIL_ZIP               VARCHAR(20),
    DES_FAC_MAIL_STATE             VARCHAR(10),
    DES_FAC_LOCATION_STREET_NO     VARCHAR(50),
    DES_FAC_LOCATION_STREET1       VARCHAR(255),
    DES_FAC_LOCATION_STREET2       VARCHAR(255),
    DES_FAC_LOCATION_CITY          VARCHAR(100),
    DES_FAC_LOCATION_ZIP           VARCHAR(20),
    DES_FAC_LOCATION_STATE         VARCHAR(10),
    DES_FAC_CONTACT_COMPANY_NAME   VARCHAR(255),
    MANIFEST_RESIDUE               VARCHAR(10),
    REJECTION                      VARCHAR(10),
    TOTAL_QUANTITY_ACUTE_KG        VARCHAR(50),
    TOTAL_QUANTITY_ACUTE_TONS      VARCHAR(50),
    TOTAL_QUANTITY_HAZ_KG          VARCHAR(50),
    TOTAL_QUANTITY_HAZ_TONS        VARCHAR(50),
    TOTAL_QUANTITY_NON_ACUTE_KG    VARCHAR(50),
    TOTAL_QUANTITY_NON_ACUTE_TONS  VARCHAR(50),
    TOTAL_QUANTITY_NON_HAZ_KG      VARCHAR(50),
    TOTAL_QUANTITY_NON_HAZ_TONS    VARCHAR(50),
    TOTAL_QUANTITY_KG              VARCHAR(50),
    TOTAL_QUANTITY_TONS            VARCHAR(50),
    BROKER_ID                      VARCHAR(50)
)


-- INSERTING ALL FILES TO EM_MANIFEST USING WHILE LOOP AND DYNAMIC SQL AND THEN EXECUTING IT WITH sp_executesql

DECLARE @i INT = 0;
DECLARE @sql NVARCHAR(MAX);
DECLARE @path VARCHAR(500);

WHILE @i <= 15
BEGIN
    SET @path = 'C:\Job Files\Projects\P2\Dataset\EM_MANIFEST\EM_MANIFEST_' + CAST(@i AS VARCHAR(10)) + '.csv';

    SET @sql = '
    BULK INSERT dbo.EM_MANIFEST
    FROM ''' + @path + '''
    WITH (
        FORMAT = ''CSV'',
        FIRSTROW = 2,
        FIELDQUOTE = ''"'',
        ROWTERMINATOR = ''0x0a'',
        TABLOCK
    );';

    EXEC sp_executesql @sql;

    SET @i += 1;
END;

--------------------------------------------------------------------------------------------------------------------------

-- EM_TRANSPORTER 

CREATE TABLE dbo.EM_TRANSPORTER (
    MANIFEST_TRACKING_NUMBER   VARCHAR(50),
    TRANSPORTER_LINE_NUMBER    VARCHAR(10),
    TRANSPORTER_ID             VARCHAR(50),
    TRANSPORTER_NAME           VARCHAR(255),
    DAYS_IN_POSSESSION         VARCHAR(10)
);

-- INSERTING ALL FILES TO EM_TRANSPORTER USING WHILE LOOP AND DYNAMIC SQL AND THEN EXECUTING IT WITH sp_executesql

DECLARE @i INT = 0;
DECLARE @sql NVARCHAR(MAX);
DECLARE @path NVARCHAR(500);

WHILE @i <= 24
BEGIN
    SET @path = 'C:\Job Files\Projects\P2\Dataset\EM_TRANSPORTER\EM_TRANSPORTER_' + CAST(@i AS VARCHAR(10)) + '.csv';

    SET @sql = '
    BULK INSERT dbo.EM_TRANSPORTER
    FROM ''' + @path + '''
    WITH (
        FORMAT = ''CSV'',
        FIRSTROW = 2,
        FIELDTERMINATOR = '','',
        ROWTERMINATOR = ''0x0a'',
        TABLOCK
    );';

    EXEC sp_executesql @sql;

    SET @i += 1;
END;

--------------------------------------------------------------------------------------------------------------------------

-- EM_WASTE_LINE 

CREATE TABLE dbo.EM_WASTE_LINE (
    MANIFEST_TRACKING_NUMBER       VARCHAR(50),
    WASTE_LINE_NUMBER              VARCHAR(10),
    DOT_HAZARDOUS                  VARCHAR(10),
    DOT_ID_NUMBER_DESCRIPTION      VARCHAR(255),
    DOT_PRINTED_INFORMATION        VARCHAR(500),
    NON_HAZ_WASTE_DESCRIPTION      VARCHAR(500),
    CONTAINER_NUMBER               VARCHAR(50),
    CONTAINER_TYPE_CODE            VARCHAR(10),
    CONTAINER_TYPE_DESCRIPTION     VARCHAR(255),
    QUANTITY                       VARCHAR(50),
    QTY_UNIT_OF_MEASURE_CODE       VARCHAR(10),
    QTY_UNIT_OF_MEASURE_DESC       VARCHAR(100),
    QUANTITY_TONS                  VARCHAR(50),
    QUANTITY_ACUTE_TONS            VARCHAR(50),
    QUANTITY_NON_ACUTE_TONS        VARCHAR(50),
    QUANTITY_KG                    VARCHAR(50),
    QUANTITY_ACUTE_KG              VARCHAR(50),
    QUANTITY_NON_ACUTE_KG          VARCHAR(50),
    MANAGEMENT_METHOD_CODE         VARCHAR(10),
    MANAGEMENT_METHOD_DESCRIPTION  VARCHAR(255),
    WASTE_RESIDUE                  VARCHAR(10),
    QUANTITY_DISCREPANCY           VARCHAR(10),
    WASTE_TYPE_DISCREPANCY         VARCHAR(10),
    BR_DENSITY                     VARCHAR(50),
    BR_DENSITY_UOM_CODE            VARCHAR(10),
    BR_DENSITY_UOM_DESCRIPTION     VARCHAR(100),
    BR_FORM_CODE                   VARCHAR(10),
    BR_FORM_CODE_DESCRIPTION       VARCHAR(255),
    BR_SOURCE_CODE                 VARCHAR(10),
    BR_SOURCE_CODE_DESCRIPTION     VARCHAR(255),
    BR_WASTE_MIN_CODE              VARCHAR(10),
    BR_WASTE_MIN_DESCRIPTION       VARCHAR(255),
    CONSENT_NUMBER                 VARCHAR(50),
    EPA_WASTE                      VARCHAR(10),
    QUANTITY_HAZ_KG                VARCHAR(50),
    QUANTITY_HAZ_TONS              VARCHAR(50),
    QUANTITY_NON_HAZ_KG            VARCHAR(50),
    QUANTITY_NON_HAZ_TONS          VARCHAR(50),
    FEDERAL_WASTE_CODES            VARCHAR(10000),
    STATE_WASTE_CODES              VARCHAR(500)
);

-- INSERTING ALL FILES TO EM_WASTE_LINE USING WHILE LOOP AND DYNAMIC SQL AND THEN EXECUTING IT WITH sp_executesql

USE p2
DECLARE @i INT = 0;
DECLARE @sql NVARCHAR(MAX);
DECLARE @path NVARCHAR(500);

WHILE @i <= 36
BEGIN
    SET @path = 'C:\Job Files\Projects\P2\Dataset\EM_WASTE_LINE\EM_WASTE_LINE_' + CAST(@i AS VARCHAR(10)) + '.csv';

    SET @sql = '
    BULK INSERT dbo.EM_WASTE_LINE
    FROM ''' + @path + '''
    WITH (
        FORMAT = ''CSV'',
        FIRSTROW = 2,
        FIELDQUOTE = ''"'',
        ROWTERMINATOR = ''0x0a'',
        TABLOCK
    );';

    EXEC sp_executesql @sql;

    SET @i += 1;
END;

--------------------------------------------------------------------------------------------------------------------------

-- EM_REJECTION

CREATE TABLE dbo.EM_REJECTION (
    MANIFEST_TRACKING_NUMBER       VARCHAR(50),
    REJECTION_TYPE                 VARCHAR(50),
    REJECTION_TRANSPORTER_ONSITE   VARCHAR(10),
    ALT_DES_FACILITY_TYPE          VARCHAR(50),
    ALT_FACILITY_ID                VARCHAR(50),
    ALT_FACILITY_NAME              VARCHAR(255),
    ALT_FAC_MAIL_STREET_NO         VARCHAR(50),
    ALT_FAC_MAIL_STREET1           VARCHAR(255),
    ALT_FAC_MAIL_STREET2           VARCHAR(255),
    ALT_FAC_MAIL_CITY              VARCHAR(100),
    ALT_FAC_MAIL_ZIP               VARCHAR(20),
    ALT_FAC_MAIL_STATE             VARCHAR(10),
    ALT_FAC_LOCATION_STREET_NO     VARCHAR(50),
    ALT_FAC_LOCATION_STREET1       VARCHAR(255),
    ALT_FAC_LOCATION_STREET2       VARCHAR(255),
    ALT_FAC_LOCATION_CITY          VARCHAR(100),
    ALT_FAC_LOCATION_ZIP           VARCHAR(20),
    ALT_FAC_LOCATION_STATE         VARCHAR(10),
    ALT_FAC_CONTACT_COMPANY_NAME   VARCHAR(255)
); 

-- INSERTING 1 FILE TO EM_REJECTION USING BULK INSERT

    BULK INSERT dbo.EM_REJECTION
    FROM 'C:\Job Files\Projects\P2\Dataset\EM_REJECTION\EM_REJECTION_0.csv'
    WITH (
        FORMAT = 'CSV',
        FIRSTROW = 2,
        FIELDQUOTE = '"',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );

--------------------------------------------------------------------------------------------------------------------------

-- EM_PCB_INFO 

CREATE TABLE dbo.EM_PCB_INFO (
    MANIFEST_TRACKING_NUMBER   VARCHAR(50),
    WASTE_LINE_NUMBER          VARCHAR(10),
    ARTICLE_CONTAINER_ID       VARCHAR(500),
    BULK_IDENTITY               VARCHAR(500),
    DATE_OF_REMOVAL             VARCHAR(8),
    LOAD_TYPE_CODE               VARCHAR(50),
    LOAD_TYPE_DESCRIPTION        VARCHAR(100),
    WASTE_TYPE                   VARCHAR(100),
    WEIGHT                       VARCHAR(50)
);


-- INSERTING ALL FILES TO EM_PCB_INFO USING WHILE LOOP AND DYNAMIC SQL AND THEN EXECUTING IT WITH sp_executesql

DECLARE @i INT = 0;
DECLARE @sql NVARCHAR(MAX);
DECLARE @path NVARCHAR(500);

WHILE @i <= 1
BEGIN
    SET @path = 'C:\Job Files\Projects\P2\Dataset\EM_PCB_INFO\EM_PCB_INFO_' + CAST(@i AS VARCHAR(10)) + '.csv';

    SET @sql = '
    BULK INSERT dbo.EM_PCB_INFO
    FROM ''' + @path + '''
    WITH (
        FORMAT = ''CSV'',
        FIRSTROW = 2,
        FIELDQUOTE = ''"'',
        ROWTERMINATOR = ''0x0a'',
        TABLOCK
    );';

    EXEC sp_executesql @sql;

    SET @i += 1;
END;

--------------------------------------------------------------------------------------------------------------------------

-- EM_IMPORT 

CREATE TABLE dbo.EM_IMPORT (
    MANIFEST_TRACKING_NUMBER         VARCHAR(50),
    PORT_OF_ENTRY_STATE              VARCHAR(10),
    PORT_OF_ENTRY_CITY               VARCHAR(100),
    FOREIGN_GENERATOR_NAME           VARCHAR(255),
    FOREIGN_GENERATOR_STREET         VARCHAR(255),
    FOREIGN_GENERATOR_CITY           VARCHAR(100),
    FOREIGN_GENERATOR_POSTAL_CODE    VARCHAR(20),
    FOREIGN_GENERATOR_PROVINCE       VARCHAR(100),
    FOREIGN_GENERATOR_COUNTRY_CODE   VARCHAR(10),
    FOREIGN_GENERATOR_COUNTRY_NAME   VARCHAR(100)
);

-- INSERTING 1 FILE TO EM_IMPORT USING BULK INSERT

    BULK INSERT dbo.EM_IMPORT
    FROM 'C:\Job Files\Projects\P2\Dataset\EM_IMPORT\EM_IMPORT_0.csv'
    WITH (
        FORMAT = 'CSV',
        FIRSTROW = 2,
        FIELDQUOTE = '"',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );

--------------------------------------------------------------------------------------------------------------------------

-- EM_EXPORT 

CREATE TABLE dbo.EM_EXPORT (
    MANIFEST_TRACKING_NUMBER       VARCHAR(50),
    EXPORTER_FACILITY_ID           VARCHAR(50),
    EXPORTER_NAME                  VARCHAR(255),
    EXPORTER_MAIL_STREET_NO        VARCHAR(50),
    EXPORTER_MAIL_STREET1          VARCHAR(255),
    EXPORTER_MAIL_STREET2          VARCHAR(255),
    EXPORTER_MAIL_CITY             VARCHAR(100),
    EXPORTER_MAIL_ZIP              VARCHAR(20),
    EXPORTER_MAIL_STATE            VARCHAR(10),
    EXPORTER_MAIL_COUNTRY          VARCHAR(100),
    EXPORTER_LOCATION_STREET_NO    VARCHAR(50),
    EXPORTER_LOCATION_STREET1      VARCHAR(255),
    EXPORTER_LOCATION_STREET2      VARCHAR(255),
    EXPORTER_LOCATION_CITY         VARCHAR(100),
    EXPORTER_LOCATION_ZIP          VARCHAR(20),
    EXPORTER_LOCATION_STATE        VARCHAR(10),
    PORT_OF_EXIT_STATE             VARCHAR(10),
    PORT_OF_EXIT_CITY              VARCHAR(100),
    FOREIGN_DES_FAC_NAME           VARCHAR(255),
    FOREIGN_DES_FAC_STREET         VARCHAR(255),
    FOREIGN_DES_FAC_CITY           VARCHAR(100),
    FOREIGN_DES_FAC_POSTAL_CODE    VARCHAR(20),
    FOREIGN_DES_FAC_PROVINCE       VARCHAR(100),
    FOREIGN_DES_FAC_COUNTRY_CODE   VARCHAR(10),
    FOREIGN_DES_FAC_COUNTRY_NAME   VARCHAR(100),
    DATE_WASTE_LEFT_US             VARCHAR(8)
);

-- INSERTING 1 FILE TO EM_EXPORT USING BULK INSERT

    BULK INSERT dbo.EM_EXPORT
    FROM 'C:\Job Files\Projects\P2\Dataset\EM_EXPORT\EM_EXPORT_0.csv'
    WITH (
        FORMAT = 'CSV',
        FIRSTROW = 2,
        FIELDQUOTE = '"',
        ROWTERMINATOR = '0x0a',
        TABLOCK
    );

--------------------------------------------------------------------------------------------------------------------------
