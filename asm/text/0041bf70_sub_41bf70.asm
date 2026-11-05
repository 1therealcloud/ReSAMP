.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b40:byte
extern unk_858c80:byte
public sub_41bf70
public loc_41bf84
.text segment byte public use32 'CODE'
sub_41bf70:
mov eax, dword ptr [esp + 4]
test byte ptr [eax + 0428h], 1
je short loc_41bf84
fld dword ptr ds:[unk_858b40]
ret
loc_41bf84:
movzx eax, byte ptr [eax + 03DDh]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fadd dword ptr ds:[unk_858c80]
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
