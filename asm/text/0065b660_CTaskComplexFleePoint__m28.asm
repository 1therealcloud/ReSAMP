.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern _rand:near
extern aTaskfleepoint:byte
extern g_ikChainMan:byte
extern sub_65b460:near
extern unk_858628:byte
extern unk_858b14:byte
public CTaskComplexFleePoint__m28
public loc_65b6a7
public loc_65b6af
public loc_65b6d4
public loc_65b6fc
public loc_65b71a
public loc_65b73d
public loc_65b73f
public loc_65b7a3
.text segment byte public use32 'CODE'
CTaskComplexFleePoint__m28:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 8]
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp eax, 0384h
je short loc_65b6af
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0387h
je short loc_65b6af
mov edi, dword ptr [esp + 0Ch]
push edi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_65b6a7
push 0FAh
push edi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_65b6a7:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
loc_65b6af:
mov al, byte ptr [esi + 038h]
test al, al
push ebp
mov ebp, dword ptr [esp + 010h]
je short loc_65b6d4
push 0
push 0
push 0
push 03DCCCCCDh
push 0
push 015Bh
mov ecx, ebp
call near ptr _ZN4CPed3SayEtjfhhh
loc_65b6d4:
mov al, byte ptr [esi + 039h]
test al, al
je short loc_65b6fc
mov eax, dword ptr [esi + 024h]
mov byte ptr [esi + 039h], 0
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], 1
mov edx, dword ptr [esi]
push ebp
mov ecx, esi
call dword ptr [edx + 024h]
jmp short loc_65b73d
loc_65b6fc:
mov al, byte ptr [esi + 030h]
test al, al
je short loc_65b73f
test al, al
je short loc_65b73f
mov al, byte ptr [esi + 031h]
test al, al
je short loc_65b71a
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], eax
mov byte ptr [esi + 031h], 0
loc_65b71a:
mov ecx, dword ptr [esi + 02Ch]
mov edx, dword ptr [esi + 028h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, edx
cmp eax, ecx
sbb al, al
inc al
test al, al
je short loc_65b73f
push 0F4h
mov ecx, esi
call near ptr sub_65b460
loc_65b73d:
mov edi, eax
loc_65b73f:
push ebp
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
jne short loc_65b7a3
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 5
jg short loc_65b7a3
push 0
push 3
push 01F4h
push 03E800000h
push 0
add esi, 0Ch
push esi
push -1
push 07D0h
push 0
push ebp
push offset aTaskfleepoint
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_65b7a3:
pop ebp
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
