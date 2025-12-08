

CREATE TABLE office.Missions(
                                id int IDENTITY(1,1) NOT NULL,
                                userID uniqueidentifier NULL,
                                MissionType bigint,
                                MissionSubject nvarchar( 2000) ,
                                FromDate datetime ,
                                EndDate datetime ,
                                FromMission nvarchar( 1000) ,
                                TOMission nvarchar( 1000) ,
                                IsResidence bit ,
                                Description nvarchar ( max ) ,
                                WentVehicle  Nvarchar ( 1000) ,
                                ReturnVehicle Nvarchar ( 1000) ,
                                active bit NULL

    , CONSTRAINT FK_MissionsType   FOREIGN KEY (MissionType )REFERENCES core.referenceInformation(ID)
    , CONSTRAINT FK_MissionsUserID   FOREIGN KEY (userID)REFERENCES core.users (ID)
) ON [PRIMARY]
    GO
    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'کاربر' , @level0type=N'SCHEMA',@level0name=N'office'
    , @level1type=N'TABLE',@level1name=N'Missions', @level2type=N'COLUMN',@level2name=N'userID'
    GO
    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'نوع ماموریت - روزانه ساعتی' , @level0type=N'SCHEMA',@level0name=N'office'
    , @level1type=N'TABLE',@level1name=N'Missions', @level2type=N'COLUMN',@level2name=N'MissionType'
    GO
    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'موضوع ماموریت' , @level0type=N'SCHEMA',@level0name=N'office'
    , @level1type=N'TABLE',@level1name=N'Missions', @level2type=N'COLUMN',@level2name=N'MissionSubject'
    GO
    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'از تاریخ' , @level0type=N'SCHEMA',@level0name=N'office'
    , @level1type=N'TABLE',@level1name=N'Missions', @level2type=N'COLUMN',@level2name=N'FromDate'
    GO
    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'تا تاریح' , @level0type=N'SCHEMA',@level0name=N'office'
    , @level1type=N'TABLE',@level1name=N'Missions', @level2type=N'COLUMN',@level2name=N'EndDate'
    GO
    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'از کجا' , @level0type=N'SCHEMA',@level0name=N'office'
    , @level1type=N'TABLE',@level1name=N'Missions', @level2type=N'COLUMN',@level2name=N'FromMission'
    GO
    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'به کجا' , @level0type=N'SCHEMA',@level0name=N'office'
    , @level1type=N'TABLE',@level1name=N'Missions', @level2type=N'COLUMN',@level2name=N'TOMission'
    GO
    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'بیتوته' , @level0type=N'SCHEMA',@level0name=N'office'
    , @level1type=N'TABLE',@level1name=N'Missions', @level2type=N'COLUMN',@level2name=N'IsResidence'
    GO
    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'شرح ماموریت' , @level0type=N'SCHEMA',@level0name=N'office'
    , @level1type=N'TABLE',@level1name=N'Missions', @level2type=N'COLUMN',@level2name=N'Description'
    GO
    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'وسیله رفت' , @level0type=N'SCHEMA',@level0name=N'office'
    , @level1type=N'TABLE',@level1name=N'Missions', @level2type=N'COLUMN',@level2name=N'WentVehicle'
    GO
    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'وسیله برگشت' , @level0type=N'SCHEMA',@level0name=N'office'
    , @level1type=N'TABLE',@level1name=N'Missions', @level2type=N'COLUMN',@level2name=N'ReturnVehicle'
    GO
    EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'فعال' , @level0type=N'SCHEMA',@level0name=N'office'
    , @level1type=N'TABLE',@level1name=N'Missions', @level2type=N'COLUMN',@level2name=N'active'
    GO
