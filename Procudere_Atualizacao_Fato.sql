USE [Lucas]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE OR ALTER PROCEDURE [dbo].[SP_BASES_PNAD_COVID_2020]
AS
BEGIN

    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY

        BEGIN TRANSACTION;

        /*------------------------------------------------------------
        ETAPA 1 - LIMPEZA DA TABELA FATO
        ------------------------------------------------------------*/
        TRUNCATE TABLE [Lucas].[dbo].[TBL_PNAD_COVID_2020];

        /*------------------------------------------------------------
        ETAPA 2 - INSERCAO CONSOLIDADA
        - Ajuste para schemas diferentes entre meses
        ------------------------------------------------------------*/
        INSERT INTO [Lucas].[dbo].[TBL_PNAD_COVID_2020]
        (
            Id,
            MonthnYear,
            Ano,
            UF,
            CAPITAL,
            RM_RIDE,
            V1022,
            V1023,
            A001A,
            A003,
            A004,
            A005,
            A006,
            A006A,
            A006B,
            A007,
            A007A,
            A008,
            A009,

            B0011, B0012, B0013, B0014, B0015, B0016, B0017, B0018, B0019,
            B00110, B00111, B00112, B00113,

            B002, B0031,

            C007B, C007C, C007D
        )
        SELECT
            CONCAT(Ano, UF) AS Id,

            /* Padronizacao do periodo */
            CONCAT(Ano,
                CASE Mes
                    WHEN '09' THEN '09'
                    WHEN '10' THEN '10'
                    WHEN '11' THEN '11'
                END
            ) AS MonthnYear,

            Ano,
            UF,
            CAPITAL,
            RM_RIDE,
            V1022,
            V1023,

            A001A,
            A003,
            A004,
            A005,
            A006,

            A006A,
            A006B,
            A007,
            A007A,
            A008,
            A009,

            B0011, B0012, B0013, B0014, B0015, B0016, B0017, B0018, B0019,
            B00110, B00111, B00112, B00113,

            B002, B0031,

            C007B, C007C, C007D

        FROM
        (
            /*--------------------------------------------------------
            NORMALIZACAO DOS SCHEMAS
            --------------------------------------------------------*/

            SELECT
                Ano, UF, CAPITAL, RM_RIDE,
                V1022, V1023,
                A001A, A003, A004, A005, A006,

                NULL AS A006A,
                NULL AS A006B,
                NULL AS A007,
                NULL AS A007A,
                NULL AS A008,
                NULL AS A009,

                B0011, B0012, B0013, B0014, B0015, B0016, B0017, B0018, B0019,
                B00110, B00111, B00112, B00113,

                B002, B0031,

                C007B, C007C, C007D,

                '09' AS Mes

            FROM [Lucas].[dbo].[TBL_PNAD_COVID_092020_temp]

            UNION ALL

            SELECT
                Ano, UF, CAPITAL, RM_RIDE,
                V1022, V1023,
                A001A, A003, A004, A005, A006,

                NULL AS A006A,
                NULL AS A006B,
                NULL AS A007,
                NULL AS A007A,
                NULL AS A008,
                NULL AS A009,

                B0011, B0012, B0013, B0014, B0015, B0016, B0017, B0018, B0019,
                B00110, B00111, B00112, B00113,

                B002, B0031,

                C007B, C007C, C007D,

                '10' AS Mes

            FROM [Lucas].[dbo].[TBL_PNAD_COVID_102020_temp]

            UNION ALL

            SELECT
                Ano, UF, CAPITAL, RM_RIDE,
                V1022, V1023,
                A001A, A003, A004, A005, A006,

                A006A,
                A006B,
                A007,
                A007A,
                A008,
                A009,

                B0011, B0012, B0013, B0014, B0015, B0016, B0017, B0018, B0019,
                B00110, B00111, B00112, B00113,

                B002, B0031,

                C007B, C007C, C007D,

                '11' AS Mes

            FROM [Lucas].[dbo].[TBL_PNAD_COVID_112020_temp]

        ) BASE;

        /*------------------------------------------------------------
        ETAPA 3 - INDICE
        ------------------------------------------------------------*/
        --CREATE CLUSTERED INDEX IDX_PNAD_COVID_2020
        --ON SELECT * FROM [Lucas].[dbo].[TBL_PNAD_COVID_2020] (Id);

        COMMIT TRANSACTION;

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH

END;
GO