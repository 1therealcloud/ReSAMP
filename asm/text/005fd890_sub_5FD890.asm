.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c8a8ac:byte
extern unk_c8a8b4:byte
public _sub_5FD890
public loc_5fd8a9
.text segment byte public use32 'CODE'
_sub_5FD890:
mov al, byte ptr [esp + 4]
test al, al
movsx eax, word ptr [ecx + 06Ch]
je short loc_5fd8a9
lea eax, [eax + eax*2]
fld dword ptr [eax*8 + unk_c8a8b4]
ret 4
loc_5fd8a9:
lea ecx, [eax + eax*2]
fld dword ptr [ecx*8 + unk_c8a8ac]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
