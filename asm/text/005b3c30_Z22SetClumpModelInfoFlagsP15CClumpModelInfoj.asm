.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21SetBaseModelInfoFlagsP14CBaseModelInfoj:near
public _Z22SetClumpModelInfoFlagsP15CClumpModelInfoj
public loc_5b3c4e
.text segment byte public use32 'CODE'
_Z22SetClumpModelInfoFlagsP15CClumpModelInfoj:
mov edx, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebx
push edx
call near ptr _Z21SetBaseModelInfoFlagsP14CBaseModelInfoj
add esp, 8
test bl, 020h
pop ebx
je short loc_5b3c4e
or byte ptr [edx + 013h], 4
ret
loc_5b3c4e:
and byte ptr [edx + 013h], 0FBh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
