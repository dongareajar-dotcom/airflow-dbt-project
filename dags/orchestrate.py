from airflow.sdk import dag, task
from airflow.providers.standard.operators.bash import BashOperator


@dag(
    schedule="@daily",
    catchup=False
)
def orchestrate():

    @task
    def ingest_cdc():
        return "Ingested CDC data"


    @task.bash
    def clean_target():
        return "rm -rf /opt/airflow/walmart_project/target && rm -rf /opt/airflow/walmart_project/logs"


    @task.bash
    def source_freshness():
        return "cd /opt/airflow/walmart_project && dbt source freshness"


    silver_Technical = BashOperator(
        task_id='silver_Technical',
        cwd='/opt/airflow/walmart_project',
        bash_command='dbt run --select silver_t'
    )


    silver_Technical_test = BashOperator(
        task_id='silver_Technical_test',
        cwd='/opt/airflow/walmart_project',
        bash_command='dbt test --select silver_t'
    )


    gold_ephimerel = BashOperator(
        task_id='gold_ephimerel',
        cwd='/opt/airflow/walmart_project',
        bash_command='dbt run --select gold_ephimerel'
    )


    gold_dimensions = BashOperator(
        task_id='gold_dimensions',
        cwd='/opt/airflow/walmart_project',
        bash_command='dbt snapshot'
    )


    gold_facts = BashOperator(
        task_id='gold_facts',
        cwd='/opt/airflow/walmart_project',
        bash_command='dbt run --select gold/fact'
    )


    ingest_cdc() >> clean_target() >> source_freshness() >> silver_Technical >> silver_Technical_test >> gold_ephimerel >> gold_dimensions >> gold_facts


orchestrate()