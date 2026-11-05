.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _sub_6A3860
public loc_6a3870
public loc_6a3884
.text segment byte public use32 'CODE'
_sub_6A3860:
mov eax, dword ptr [esp + 4]
cmp eax, 03E8h
jae short loc_6a3870
mov eax, 03E8h
loc_6a3870:
mov dl, byte ptr [esp + 8]
test dl, dl
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
je short loc_6a3884
add edx, 0FFFFFE0Ch
loc_6a3884:
mov dword ptr [ecx + 0874h], edx
add edx, eax
mov dword ptr [ecx + 0870h], edx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
