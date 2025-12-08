USE [payamsam_Main]
GO

/****** Object:  Table [office].[offTimeRemain]    Script Date: 17/09/1404 10:56:11 ب.ظ ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [office].[offTimeRemain](
    [id] [int] IDENTITY(1,1) NOT NULL,
    [userID] [uniqueidentifier] NULL,
    [year_] [int] NULL,
    [remainDate] [datetime] NULL,
    [regDate] [datetime] NULL,
    [remainDay] [int] NULL,
    [remainHour] [int] NULL,
    [remainMin] [int] NULL,
    [lastYearremainDay] [int] NULL,
    [lastYearremainHour] [int] NULL,
    [lastYearremainMin] [int] NULL,
    [active] [bit] NULL
    ) ON [PRIMARY]
    GO

ALTER TABLE [office].[offTimeRemain]  WITH CHECK ADD  CONSTRAINT [FK_offTimeRemainUserID] FOREIGN KEY([userID])
    REFERENCES [Core].[users] ([ID])
    GO

ALTER TABLE [office].[offTimeRemain] CHECK CONSTRAINT [FK_offTimeRemainUserID]
    GO

    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'کاربر' , @level0type=N'SCHEMA',@level0name=N'office', @level1type=N'TABLE',@level1name=N'offTimeRemain', @level2type=N'COLUMN',@level2name=N'userID'
    GO

    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'سال محاسبه' , @level0type=N'SCHEMA',@level0name=N'office', @level1type=N'TABLE',@level1name=N'offTimeRemain', @level2type=N'COLUMN',@level2name=N'year_'
    GO

    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'تاریخ محاسبه' , @level0type=N'SCHEMA',@level0name=N'office', @level1type=N'TABLE',@level1name=N'offTimeRemain', @level2type=N'COLUMN',@level2name=N'remainDate'
    GO

    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'تاریخ محاسبه' , @level0type=N'SCHEMA',@level0name=N'office', @level1type=N'TABLE',@level1name=N'offTimeRemain', @level2type=N'COLUMN',@level2name=N'regDate'
    GO

    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'ساعت مانده' , @level0type=N'SCHEMA',@level0name=N'office', @level1type=N'TABLE',@level1name=N'offTimeRemain', @level2type=N'COLUMN',@level2name=N'remainHour'
    GO

    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'دقیقه مانده' , @level0type=N'SCHEMA',@level0name=N'office', @level1type=N'TABLE',@level1name=N'offTimeRemain', @level2type=N'COLUMN',@level2name=N'remainMin'
    GO

    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'روز مانده سال قبل' , @level0type=N'SCHEMA',@level0name=N'office', @level1type=N'TABLE',@level1name=N'offTimeRemain', @level2type=N'COLUMN',@level2name=N'lastYearremainDay'
    GO

    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'ساعت مانده سال قبل' , @level0type=N'SCHEMA',@level0name=N'office', @level1type=N'TABLE',@level1name=N'offTimeRemain', @level2type=N'COLUMN',@level2name=N'lastYearremainHour'
    GO

    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'دقیقه مانده سال قبل' , @level0type=N'SCHEMA',@level0name=N'office', @level1type=N'TABLE',@level1name=N'offTimeRemain', @level2type=N'COLUMN',@level2name=N'lastYearremainMin'
    GO


