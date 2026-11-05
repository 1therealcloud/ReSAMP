.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern g_ikChainMan:byte
extern sub_5e0360:near
public _ZN19CTaskComplexPartner14ControlSubTaskEP4CPed
public loc_6840ec
public loc_684115
public loc_684126
public loc_684152
public loc_684159
public loc_684188
.text segment byte public use32 'CODE'
_ZN19CTaskComplexPartner14ControlSubTaskEP4CPed:
push esi
mov esi, ecx
cmp byte ptr [esi + 059h], 1
push edi
mov edi, dword ptr [esp + 0Ch]
jg short loc_6840ec
mov eax, dword ptr [esi + 038h]
test eax, eax
je short loc_6840ec
mov al, byte ptr [esi + 05Ch]
test al, al
je short loc_684126
loc_6840ec:
mov eax, dword ptr [esi + 038h]
test eax, eax
je short loc_684115
mov ecx, dword ptr [esi + 034h]
mov eax, dword ptr [eax + 047Ch]
push ecx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_684115
cmp dword ptr [eax + 038h], edi
jne short loc_684115
mov al, byte ptr [esi + 05Ch]
test al, al
je short loc_684126
loc_684115:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [eax + 018h]
test al, al
jne short loc_684152
loc_684126:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0387h
jne short loc_684159
inc word ptr [esi + 070h]
cmp word ptr [esi + 070h], 096h
jle short loc_684159
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [eax + 018h]
test al, al
je short loc_684159
loc_684152:
pop edi
xor eax, eax
pop esi
ret 4
loc_684159:
push 1
mov ecx, edi
call near ptr sub_5e0360
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 02Ch]
push edi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_684188
push 01F4h
push edi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_684188:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
.text ends
end
