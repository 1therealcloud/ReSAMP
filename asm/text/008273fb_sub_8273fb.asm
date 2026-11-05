.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?IsExceptionObjectToBeDestroyed@@YAHPAX@Z:near
extern ___DestructExceptionObject:near
extern __abnormal_termination:near
extern __getptd:near
extern sub_821748:near
public sub_8273fb
public loc_82745e
.text segment byte public use32 'CODE'
sub_8273fb:
mov eax, dword ptr [ebp - 024h]
mov dword ptr [edi - 4], eax
push dword ptr [ebp - 030h]
call near ptr sub_821748
pop ecx
call near ptr __getptd
mov ecx, dword ptr [ebp - 034h]
mov dword ptr [eax + 078h], ecx
call near ptr __getptd
mov ecx, dword ptr [ebp - 038h]
mov dword ptr [eax + 07Ch], ecx
cmp dword ptr [esi], 0E06D7363h
jne short loc_82745e
cmp dword ptr [esi + 010h], 3
jne short loc_82745e
cmp dword ptr [esi + 014h], 019930520h
jne short loc_82745e
cmp dword ptr [ebp - 020h], 0
jne short loc_82745e
cmp dword ptr [ebp - 01Ch], 0
je short loc_82745e
push dword ptr [esi + 018h]
call near ptr ?IsExceptionObjectToBeDestroyed@@YAHPAX@Z
pop ecx
test eax, eax
je short loc_82745e
call near ptr __abnormal_termination
push eax
push esi
call near ptr ___DestructExceptionObject
pop ecx
pop ecx
loc_82745e:
ret
.text ends
end
