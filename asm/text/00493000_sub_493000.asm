.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts26NumberOfScriptSearchLightsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __addScriptObject:near
extern unk_a94d68:byte
extern unk_a94d69:byte
extern unk_a94d6a:byte
extern unk_a94d6b:byte
extern unk_a94d70:byte
extern unk_a94d74:byte
extern unk_a94d78:byte
extern unk_a94d7c:byte
extern unk_a94d80:byte
extern unk_a94d84:byte
extern unk_a94d88:byte
extern unk_a94d8c:byte
extern unk_a94d90:byte
extern unk_a94d94:byte
extern unk_a94d98:byte
extern unk_a94d9c:byte
extern unk_a94da0:byte
extern unk_a94da4:byte
extern unk_a94da8:byte
extern unk_a94dac:byte
extern unk_a94db0:byte
extern unk_a94db4:byte
extern unk_a94db8:byte
extern unk_a94dbc:byte
extern unk_a94de4:byte
public sub_493000
public loc_493012
public loc_493027
public loc_4930d8
public loc_4930f0
public loc_493100
public loc_493116
public loc_49312e
public loc_493147
.text segment byte public use32 'CODE'
sub_493000:
mov al, byte ptr ds:[unk_a94d68]
push ebx
push ebp
xor ebx, ebx
xor ebp, ebp
cmp al, bl
push esi
je short loc_493027
xor eax, eax
loc_493012:
cmp eax, 03E0h
jae short loc_493027
mov cl, byte ptr [eax + unk_a94de4]
add eax, 07Ch
inc ebp
cmp cl, bl
jne short loc_493012
loc_493027:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
mov esi, ebp
imul esi, esi, 07Ch
mov byte ptr [esi + unk_a94d69], bl
mov byte ptr [esi + unk_a94d6b], 080h
mov al, 1
mov byte ptr [esi + unk_a94d68], al
mov byte ptr [esi + unk_a94d6a], al
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + unk_a94d70], eax
mov eax, dword ptr [esp + 020h]
mov dword ptr [esi + unk_a94d74], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + unk_a94d78], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [esi + unk_a94d7c], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esi + unk_a94d80], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esi + unk_a94d84], edx
mov dword ptr [esi + unk_a94d8c], ecx
mov dword ptr [esi + unk_a94d88], eax
mov dword ptr [esi + unk_a94d90], ebx
mov dword ptr [esi + unk_a94d94], ebx
mov dword ptr [esi + unk_a94d98], ebx
push edi
mov dword ptr [esi + unk_a94d9c], ebx
mov dword ptr [esi + unk_a94da0], ebx
mov dword ptr [esi + unk_a94da4], ebx
mov ecx, dword ptr [esi + unk_a94db0]
cmp ecx, ebx
lea edi, [esi + unk_a94db0]
mov dword ptr [esi + unk_a94da8], ebx
je short loc_4930d8
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4930d8:
mov ecx, dword ptr [esi + unk_a94dac]
cmp ecx, ebx
mov dword ptr [edi], ebx
lea edi, [esi + unk_a94dac]
je short loc_4930f0
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_4930f0:
mov ecx, dword ptr [esp + 020h]
cmp ecx, ebx
mov dword ptr [edi], ecx
je short loc_493100
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_493100:
mov ecx, dword ptr [esi + unk_a94db4]
cmp ecx, ebx
lea edi, [esi + unk_a94db4]
je short loc_493116
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_493116:
mov ecx, dword ptr [esi + unk_a94db8]
cmp ecx, ebx
mov dword ptr [edi], ebx
lea edi, [esi + unk_a94db8]
je short loc_49312e
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_49312e:
mov ecx, dword ptr [esi + unk_a94dbc]
cmp ecx, ebx
lea esi, [esi + unk_a94dbc]
mov dword ptr [edi], ebx
pop edi
je short loc_493147
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_493147:
inc word ptr ds:[_ZN11CTheScripts26NumberOfScriptSearchLightsE]
push 2
push ebp
mov dword ptr [esi], ebx
call near ptr __addScriptObject
add esp, 8
pop esi
pop ebp
pop ebx
ret
db 090h
.text ends
end
