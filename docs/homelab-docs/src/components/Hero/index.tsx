import React from "react";
import Link from "@docusaurus/Link";
import useDocusaurusContext from "@docusaurus/useDocusaurusContext";
import styles from "./styles.module.css";

export default function Hero() {
  const { siteConfig } = useDocusaurusContext();
  const github = siteConfig.customFields?.github as
    | {
        repo: string;
        stars?: number;
        version?: string;
      }
    | undefined;

  return (
    <section className={styles.hero}>
      <div className={styles.heroFrame}>
        <div className={styles.heroLayout}>
          {/* Meta / GitHub */}
          <div className={`${styles.frame} ${styles.heroMeta}`}>
            {github && (
              <a
                href={`https://github.com/${github.repo}`}
                target="_blank"
                rel="noopener noreferrer"
                className={styles.githubBadge}
              >
                <span>GitHub</span>
                {github.version && <span>{github.version}</span>}
                {github.stars !== undefined && <span>★ {github.stars}</span>}
              </a>
            )}
          </div>

          {/* Title + Subtitle */}
          <div className={`${styles.frame} ${styles.heroText}`}>
            <h1 className={styles.title}>Thammy’s Homelab</h1>
            <p className={styles.subtitle}>
              A private cloud framework — minimal, automated and reproducible.
            </p>
          </div>

          {/* Actions */}
          <div className={`${styles.frame} ${styles.heroActions}`}>
            <Link className="button button--primary" to="/docs/intro">
              Get started
            </Link>
            <Link
              className="button button--secondary"
              to="/docs/services/pangolin"
            >
              View services
            </Link>
          </div>
        </div>
      </div>
    </section>
  );
}
