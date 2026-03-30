import os
import shutil
import sys
import argparse

def sync_plugin(plugin_name, source_base, dest_base, strategy='merge'):
    """
    Syncs agents, skills, and commands from a plugin to the .agent folder.
    Strategy: 'merge' (suffix conflicts), 'overwrite', or 'skip'.
    """
    plugin_path = os.path.join(source_base, 'plugins', plugin_name)
    if not os.path.exists(plugin_path):
        print(f"❌ Plugin '{plugin_name}' not found at {plugin_path}")
        return

    print(f"🔄 Syncing plugin: {plugin_name}...")

    # 1. Sync Agents
    agents_src = os.path.join(plugin_path, 'agents')
    agents_dest = os.path.join(dest_base, 'agents')
    if os.path.exists(agents_src):
        for f in os.listdir(agents_src):
            if f.endswith('.md'):
                src_file = os.path.join(agents_src, f)
                target_name = f
                dest_file = os.path.join(agents_dest, target_name)
                
                if os.path.exists(dest_file) and strategy == 'merge':
                    target_name = f.replace('.md', '_sync.md')
                    dest_file = os.path.join(agents_dest, target_name)
                
                shutil.copy2(src_file, dest_file)
                print(f"  ✅ Agent: {target_name}")

    # 2. Sync Skills
    skills_src_root = os.path.join(plugin_path, 'skills')
    skills_dest_root = os.path.join(dest_base, 'skills')
    if os.path.exists(skills_src_root):
        for skill_dir in os.listdir(skills_src_root):
            src_skill_path = os.path.join(skills_src_root, skill_dir)
            if os.path.isdir(src_skill_path):
                dest_skill_path = os.path.join(skills_dest_root, skill_dir)
                
                # Check for SKILL.md
                skill_md_src = os.path.join(src_skill_path, 'SKILL.md')
                if os.path.exists(skill_md_src):
                    if os.path.exists(dest_skill_path) and strategy == 'merge':
                        # For skills, suffix the directory name
                        dest_skill_path = os.path.join(skills_dest_root, f"{skill_dir}_sync")
                    
                    os.makedirs(dest_skill_path, exist_ok=True)
                    shutil.copy2(skill_md_src, os.path.join(dest_skill_path, 'SKILL.md'))
                    print(f"  ✅ Skill: {os.path.basename(dest_skill_path)}")

    # 3. Sync Commands (Workflows)
    commands_src = os.path.join(plugin_path, 'commands')
    workflows_dest = os.path.join(dest_base, 'workflows')
    if os.path.exists(commands_src):
        for f in os.listdir(commands_src):
            if f.endswith('.md'):
                src_file = os.path.join(commands_src, f)
                target_name = f
                dest_file = os.path.join(workflows_dest, target_name)
                
                if os.path.exists(dest_file) and strategy == 'merge':
                    target_name = f.replace('.md', '_sync.md')
                    dest_file = os.path.join(workflows_dest, target_name)
                
                shutil.copy2(src_file, dest_file)
                print(f"  ✅ Workflow: {target_name}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Sync plugins from marketplace to .agent folder")
    parser.add_argument("plugin", help="Name of the plugin to sync")
    parser.add_argument("--source", default="agents", help="Path to the cloned agents repo")
    parser.add_argument("--dest", default=".agent", help="Path to the .agent folder")
    parser.add_argument("--strategy", default="merge", choices=['merge', 'overwrite', 'skip'], help="Conflict strategy")
    
    args = parser.parse_args()
    sync_plugin(args.plugin, args.source, args.dest, args.strategy)
