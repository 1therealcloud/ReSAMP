.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicle18m_aSpecialColModelE:byte
extern _ZN9CColModel22RemoveCollisionVolumesEv:near
extern unk_c1cd38:byte
public _ZN8CVehicle8ShutdownEv
public loc_6d0b46
public loc_6d0b54
.text segment byte public use32 'CODE'
_ZN8CVehicle8ShutdownEv:
push esi
mov esi, offset _ZN8CVehicle18m_aSpecialColModelE
loc_6d0b46:
mov eax, dword ptr [esi + 02Ch]
test eax, eax
je short loc_6d0b54
mov ecx, esi
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
loc_6d0b54:
add esi, 030h
cmp esi, offset unk_c1cd38
jl short loc_6d0b46
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
