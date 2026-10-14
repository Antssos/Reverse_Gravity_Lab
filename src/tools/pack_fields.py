"""Shorten internal record fields in shipped code and encoded plans only."""
import re
FIELDS="grounded jump_age land_age old_y robot_size substeps player_g battery_g jump_height vertical_top vertical_bottom platform_width fixed_width moving_width capacity interval ceiling floor launch_dir ceiling_only is_mover waiting falling_pit".split()
GLOBALS="accident_age reverse_origin_x reverse_origin_y title_entry_x title_entry_y robot_entry_x robot_entry_y flip_cooldown interact_before reverse_before jump_before collection_guidance delivery_unlocked delivery_wait deposit_notice tutorial_cached tutorial_page brief_age brief_page dialog_line death_line fail_reason lab_reason facing_left roof_blast_width".split()
GLOBAL_ALIASES={field:"v"+str(i) for i,field in enumerate(GLOBALS)}
ALIASES={field:"q"+str(i) for i,field in enumerate(FIELDS)}
def pack(code):
    parts=re.split(r'("(?:\\.|[^"\\])*")',code)
    for i,text in enumerate(parts):
        for field,short in ALIASES.items():
            if i%2:
                text=re.sub(r"(?<=\|)"+field+r"\b",short,text)
                text=re.sub(r"(?<!\w)"+field+r"(?=:)",short,text)
                text=re.sub(r"\."+field+r"\b","."+short,text)
                if re.fullmatch(r'"[\w,]+"',text):text=re.sub(r"\b"+field+r"\b",short,text)
            else:
                text=re.sub(r"\."+field+r"\b","."+short,text)
                text=re.sub(r"\b"+field+r"\b",short,text)
        for field,short in GLOBAL_ALIASES.items():
            if i%2:
                text=re.sub(r"(?<=\|)"+field+r"\b",short,text)
                text=re.sub(r"(?<!\w)"+field+r"(?=:)",short,text)
                text=re.sub(r"(?<!\w)g"+field+r"\b","g"+short,text)
                text=re.sub(r"\."+field+r"\b","."+short,text)
                if re.fullmatch(r'"[\w,]+"',text):text=re.sub(r"\b"+field+r"\b",short,text)
            else:text=re.sub(r"\b"+field+r"\b",short,text)
        parts[i]=text
    return ''.join(parts)
