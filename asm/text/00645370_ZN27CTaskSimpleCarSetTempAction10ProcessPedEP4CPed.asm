.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskSimpleCarDrive10ProcessPedEP4CPed:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public _ZN27CTaskSimpleCarSetTempAction10ProcessPedEP4CPed
public loc_645395
public loc_6453bc
public loc_6453c4
public loc_6453fb
public loc_645409
.text segment byte public use32 'CODE'
_ZN27CTaskSimpleCarSetTempAction10ProcessPedEP4CPed:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 8]
test eax, eax
lea esi, [edi + 8]
jne short loc_645395
mov ecx, dword ptr [ebp + 058Ch]
test ecx, ecx
mov dword ptr [esi], ecx
je short loc_645395
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_645395:
push ebp
mov ecx, edi
call near ptr _ZN19CTaskSimpleCarDrive10ProcessPedEP4CPed
test al, al
je short loc_6453c4
mov eax, dword ptr [esi]
test eax, eax
je short loc_6453c4
mov byte ptr [eax + 03BBh], 0
mov eax, dword ptr [esi]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + 03BCh], ecx
loc_6453bc:
pop edi
pop esi
mov al, 1
pop ebp
ret 4
loc_6453c4:
mov eax, dword ptr [esi]
test eax, eax
je short loc_645409
mov ecx, dword ptr [edi + 060h]
test ecx, ecx
je short loc_6453fb
mov dl, cl
mov byte ptr [eax + 03BBh], dl
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [edi + 064h]
add eax, ecx
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 03BCh], eax
mov dword ptr [edi + 060h], 0
pop edi
pop esi
xor al, al
pop ebp
ret 4
loc_6453fb:
test eax, eax
je short loc_645409
mov cl, byte ptr [eax + 03BBh]
test cl, cl
je short loc_6453bc
loc_645409:
pop edi
pop esi
xor al, al
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
