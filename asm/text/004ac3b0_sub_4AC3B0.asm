.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public _sub_4AC3B0
public loc_4ac3c3
.text segment byte public use32 'CODE'
_sub_4AC3B0:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
test ecx, ecx
mov dword ptr [esi], ecx
je short loc_4ac3c3
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4ac3c3:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ecx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, edx
mov dword ptr [esi + 0Ch], eax
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
