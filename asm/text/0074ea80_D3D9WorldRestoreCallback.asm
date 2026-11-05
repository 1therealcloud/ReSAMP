.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9251c:byte
extern unk_c92520:byte
public _D3D9WorldRestoreCallback
public loc_74ea8b
public loc_74ea99
public loc_74eaa6
.text segment byte public use32 'CODE'
_D3D9WorldRestoreCallback:
mov eax, dword ptr ds:[unk_c9251c]
test eax, eax
je short loc_74ea8b
call eax
loc_74ea8b:
mov eax, dword ptr ds:[unk_c92520]
test eax, eax
je short loc_74eaa6
mov ecx, 0FFFh
loc_74ea99:
mov edx, dword ptr [eax]
mov word ptr [edx + 0Ch], cx
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_74ea99
loc_74eaa6:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
