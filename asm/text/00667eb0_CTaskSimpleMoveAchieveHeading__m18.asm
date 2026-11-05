.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN4CPed18RestoreHeadingRateEv:near
extern g_ikChainMan:byte
public CTaskSimpleMoveAchieveHeading__m18
public loc_667edd
public loc_667efe
.text segment byte public use32 'CODE'
CTaskSimpleMoveAchieveHeading__m18:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
test byte ptr [edi + 014h], 1
je short loc_667edd
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_667edd
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_667edd:
cmp dword ptr [esp + 010h], 2
jne short loc_667efe
fld dword ptr [esi + 0558h]
mov ecx, esi
fstp dword ptr [esi + 055Ch]
call near ptr _ZN4CPed18RestoreHeadingRateEv
pop edi
mov al, 1
pop esi
ret 0Ch
loc_667efe:
mov dword ptr [edi + 010h], 040C90FDBh
fld dword ptr [esi + 0558h]
fstp dword ptr [esi + 055Ch]
pop edi
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
