.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _sub_66AB40:near
extern g_ikChainMan:byte
extern sub_66ad10:near
extern unk_858b90:byte
extern unk_86c8fc:byte
extern unk_86c938:byte
public CTaskComplexAvoidEntity__m28
public loc_66adf7
public loc_66ae1d
public loc_66ae3c
public loc_66ae43
public loc_66ae52
public loc_66ae55
public loc_66ae61
public loc_66ae64
public loc_66aeb4
.text segment byte public use32 'CODE'
CTaskComplexAvoidEntity__m28:
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0Ch]
test eax, eax
jne short loc_66adf7
test byte ptr [edi + 050h], 1
je short loc_66ae3c
mov esi, dword ptr [esp + 0Ch]
jmp short loc_66ae1d
loc_66adf7:
mov esi, dword ptr [esp + 0Ch]
push esi
mov ecx, edi
call near ptr _sub_66AB40
mov eax, dword ptr [esi + 047Ch]
mov ecx, dword ptr [eax + 0274h]
cmp ecx, dword ptr ds:[unk_86c938]
jle short loc_66ae43
test byte ptr [edi + 050h], 1
je short loc_66ae3c
loc_66ae1d:
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_66ae3c
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_66ae3c:
pop edi
xor eax, eax
pop esi
ret 4
loc_66ae43:
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66ae52
add ecx, 030h
jmp short loc_66ae55
loc_66ae52:
lea ecx, [eax + 4]
loc_66ae55:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_66ae61
add eax, 030h
jmp short loc_66ae64
loc_66ae61:
lea eax, [esi + 4]
loc_66ae64:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr ds:[unk_86c8fc]
fmul dword ptr ds:[unk_86c8fc]
fmul dword ptr ds:[unk_858b90]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_66aeb4
push esi
mov ecx, edi
call near ptr sub_66ad10
pop edi
xor eax, eax
pop esi
ret 4
loc_66aeb4:
mov eax, dword ptr [edi + 8]
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
