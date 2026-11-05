.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b745cc:byte
public _sub_553740
.text segment byte public use32 'CODE'
_sub_553740:
mov eax, dword ptr ds:[unk_b745cc]
fld dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_b745cc]
fstp dword ptr [edx + 4]
mov eax, dword ptr ds:[unk_b745cc]
add eax, 8
mov dword ptr ds:[unk_b745cc], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
