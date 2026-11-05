.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CDamageManager15SetEngineStatusEj:near
extern _ZN5CFire10ExtinguishEv:near
extern _ZN5CFire22CreateFxSysForStrengthEP5RwV3dP11RwMatrixTag:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK14CDamageManager15GetEngineStatusEv:near
extern __addScriptObject:near
extern sub_539e50:near
extern unk_b728e0:byte
public CFireManager__startFire2
public loc_53a2a7
public loc_53a2c3
public loc_53a2ed
public loc_53a308
public loc_53a342
public loc_53a355
public loc_53a363
public loc_53a373
public loc_53a3bb
public loc_53a3be
public loc_53a3db
public loc_53a3f1
public loc_53a3f4
public loc_53a411
public loc_53a414
public loc_53a41b
.text segment byte public use32 'CODE'
CFireManager__startFire2:
sub esp, 010h
push ebx
push esi
push edi
mov edi, dword ptr [esp + 024h]
test edi, edi
mov ebx, ecx
mov dword ptr [esp + 0Ch], ebx
je short loc_53a2ed
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
jne short loc_53a2a7
mov eax, dword ptr [edi + 0730h]
test eax, eax
je short loc_53a2ed
and byte ptr [eax], 0FDh
mov ecx, dword ptr [edi + 0730h]
call near ptr _ZN5CFire10ExtinguishEv
jmp short loc_53a2ed
loc_53a2a7:
cmp al, 2
jne short loc_53a2ed
mov eax, dword ptr [edi + 0490h]
test eax, eax
je short loc_53a2c3
and byte ptr [eax], 0FDh
mov ecx, dword ptr [edi + 0490h]
call near ptr _ZN5CFire10ExtinguishEv
loc_53a2c3:
mov eax, dword ptr [edi + 0590h]
test eax, eax
jne short loc_53a2ed
lea esi, [edi + 05A0h]
mov ecx, esi
call near ptr _ZNK14CDamageManager15GetEngineStatusEv
cmp eax, 0E1h
jb short loc_53a2ed
push 0D7h
mov ecx, esi
call near ptr _ZN14CDamageManager15SetEngineStatusEj
loc_53a2ed:
push 1
mov ecx, ebx
call near ptr sub_539e50
mov esi, eax
test esi, esi
jne short loc_53a308
pop edi
pop esi
or eax, 0FFFFFFFFh
pop ebx
add esp, 010h
ret 018h
loc_53a308:
mov dl, byte ptr [esi]
or dl, 7
mov byte ptr [esi], dl
mov al, dl
push ebp
mov ebp, dword ptr [esp + 024h]
mov edx, ebp
mov ebx, dword ptr [edx]
lea ecx, [esi + 4]
mov dword ptr [ecx], ebx
mov ebx, dword ptr [edx + 4]
and al, 0F7h
mov dword ptr [ecx + 4], ebx
mov edx, dword ptr [edx + 8]
or al, 010h
mov byte ptr [esi], al
movsx eax, byte ptr [esp + 034h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr ds:[unk_b728e0]
cmp eax, ecx
jl short loc_53a342
mov eax, ecx
loc_53a342:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea ebx, [esi + 010h]
mov byte ptr [esi + 020h], al
je short loc_53a355
push ebx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_53a355:
test edi, edi
mov dword ptr [ebx], edi
je short loc_53a363
push ebx
mov ecx, edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_53a363:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea ebx, [esi + 014h]
je short loc_53a373
push ebx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_53a373:
test edi, edi
fild dword ptr [esp + 038h]
mov dword ptr [ebx], 0
fstp dword ptr [esi + 01Ch]
je near ptr loc_53a411
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 014h], 0
jne short loc_53a3db
mov eax, dword ptr [edi + 014h]
test eax, eax
mov dword ptr [edi + 0730h], esi
je short loc_53a3bb
add eax, 030h
jmp short loc_53a3be
loc_53a3bb:
lea eax, [edi + 4]
loc_53a3be:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], edx
mov eax, dword ptr [eax + 8]
push 0
lea ecx, [esp + 018h]
mov dword ptr [esp + 020h], eax
push ecx
jmp short loc_53a414
loc_53a3db:
cmp al, 2
jne short loc_53a41b
mov eax, dword ptr [edi + 014h]
test eax, eax
mov dword ptr [edi + 0490h], esi
je short loc_53a3f1
add eax, 030h
jmp short loc_53a3f4
loc_53a3f1:
lea eax, [edi + 4]
loc_53a3f4:
mov edx, dword ptr [eax]
mov dword ptr [esp + 014h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [eax + 8]
push 0
lea eax, [esp + 018h]
mov dword ptr [esp + 020h], edx
push eax
jmp short loc_53a414
loc_53a411:
push 0
push ebp
loc_53a414:
mov ecx, esi
call near ptr _ZN5CFire22CreateFxSysForStrengthEP5RwV3dP11RwMatrixTag
loc_53a41b:
sub esi, dword ptr [esp + 010h]
mov eax, 066666667h
imul esi
sar edx, 4
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
push 5
push edx
call near ptr __addScriptObject
add esp, 8
pop ebp
pop edi
pop esi
pop ebx
add esp, 010h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
