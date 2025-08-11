BEGIN TRY

BEGIN TRAN;

-- CreateTable
CREATE TABLE [dbo].[User] (
    [id] INT NOT NULL IDENTITY(1,1),
    [name] NVARCHAR(1000) NOT NULL,
    [email] NVARCHAR(1000) NOT NULL,
    [password] NVARCHAR(1000) NOT NULL,
    [phone] NVARCHAR(1000) NOT NULL,
    [role] NVARCHAR(1000) NOT NULL,
    [department] NVARCHAR(1000) NOT NULL,
    [updatedAt] DATETIME2 NOT NULL,
    [createdAt] DATETIME2 NOT NULL CONSTRAINT [User_createdAt_df] DEFAULT CURRENT_TIMESTAMP,
    [status] NVARCHAR(1000) NOT NULL CONSTRAINT [User_status_df] DEFAULT 'active',
    [joinDate] DATETIME2 NOT NULL CONSTRAINT [User_joinDate_df] DEFAULT CURRENT_TIMESTAMP,
    [leadsAssigned] INT CONSTRAINT [User_leadsAssigned_df] DEFAULT 0,
    [leadsConverted] INT CONSTRAINT [User_leadsConverted_df] DEFAULT 0,
    CONSTRAINT [User_pkey] PRIMARY KEY CLUSTERED ([id]),
    CONSTRAINT [User_email_key] UNIQUE NONCLUSTERED ([email])
);

-- CreateTable
CREATE TABLE [dbo].[FollowUpHistory] (
    [id] INT NOT NULL IDENTITY(1,1),
    [description] NVARCHAR(1000) NOT NULL,
    [notes] NVARCHAR(1000),
    [status] NVARCHAR(1000) NOT NULL,
    [priority] NVARCHAR(1000) NOT NULL,
    [createdAt] DATETIME2 NOT NULL CONSTRAINT [FollowUpHistory_createdAt_df] DEFAULT CURRENT_TIMESTAMP,
    [leadId] INT NOT NULL,
    CONSTRAINT [FollowUpHistory_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[Lead] (
    [id] INT NOT NULL IDENTITY(1,1),
    [leadName] NVARCHAR(1000) NOT NULL CONSTRAINT [Lead_leadName_df] DEFAULT '',
    [companyName] NVARCHAR(1000) NOT NULL,
    [email] NVARCHAR(1000) NOT NULL,
    [contactPerson] NVARCHAR(1000) NOT NULL,
    [phone] NVARCHAR(1000) NOT NULL,
    [assignee] NVARCHAR(1000) NOT NULL,
    [priority] NVARCHAR(1000) NOT NULL,
    [status] NVARCHAR(1000) NOT NULL,
    [leadSource] NVARCHAR(1000) NOT NULL CONSTRAINT [Lead_leadSource_df] DEFAULT '',
    [notes] NVARCHAR(1000),
    [nextFollowUpDate] DATETIME2,
    [followUpTime] DATETIME2,
    [service] NVARCHAR(1000) NOT NULL CONSTRAINT [Lead_service_df] DEFAULT '',
    [location] NVARCHAR(1000),
    CONSTRAINT [Lead_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[CallLog] (
    [id] INT NOT NULL IDENTITY(1,1),
    [leadId] INT NOT NULL,
    [name] NVARCHAR(1000) NOT NULL,
    [email] NVARCHAR(1000) NOT NULL,
    [phone] NVARCHAR(1000) NOT NULL,
    [description] NVARCHAR(1000) NOT NULL,
    [createdAt] DATETIME2 NOT NULL CONSTRAINT [CallLog_createdAt_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [CallLog_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[Role] (
    [id] INT NOT NULL IDENTITY(1,1),
    [name] NVARCHAR(1000) NOT NULL,
    CONSTRAINT [Role_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- AddForeignKey
ALTER TABLE [dbo].[FollowUpHistory] ADD CONSTRAINT [FollowUpHistory_leadId_fkey] FOREIGN KEY ([leadId]) REFERENCES [dbo].[Lead]([id]) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[CallLog] ADD CONSTRAINT [CallLog_leadId_fkey] FOREIGN KEY ([leadId]) REFERENCES [dbo].[Lead]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

COMMIT TRAN;

END TRY
BEGIN CATCH

IF @@TRANCOUNT > 0
BEGIN
    ROLLBACK TRAN;
END;
THROW

END CATCH
