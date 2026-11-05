.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN14CBaseModelInfo6AddRefEv:near
extern aGhands:byte
extern sub_61b2f0:near
extern unk_8d2e38:byte
extern unk_8e6b98:byte
extern unk_8e6bac:byte
extern unk_8e6bc0:byte
extern unk_8e6bd4:byte
extern unk_961adc:byte
extern unk_a9b6f0:byte
extern unk_a9b6f4:byte
extern unk_a9b6f8:byte
extern unk_a9b6fc:byte
public ?controlSubTask@CTaskComplexHandsignalAnim@@UAEPAVCTask@@PAVCPed@@@Z
public loc_61b5ac
public loc_61b5bb
public loc_61b5db
public loc_61b5e4
public loc_61b602
public loc_61b611
public loc_61b631
public loc_61b638
public loc_61b640
public loc_61b667
public loc_61b68d
public loc_61b69d
public loc_61b6c3
.text segment byte public use32 'CODE'
?controlSubTask@CTaskComplexHandsignalAnim@@UAEPAVCTask@@PAVCPed@@@Z:
push esi
mov esi, ecx
mov al, byte ptr [esi + 014h]
test al, 8
push edi
mov edi, dword ptr [esi + 8]
je short loc_61b5e4
cmp byte ptr ds:[unk_8e6bc0], 1
jne short loc_61b5ac
test al, 1
jne short loc_61b5bb
mov ecx, dword ptr ds:[unk_a9b6f8]
call near ptr _ZN14CBaseModelInfo6AddRefEv
or byte ptr [esi + 014h], 1
jmp short loc_61b5bb
loc_61b5ac:
push 8
push 018Ch
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_61b5bb:
cmp byte ptr ds:[unk_8e6bd4], 1
jne short loc_61b5db
test byte ptr [esi + 014h], 2
jne short loc_61b640
mov ecx, dword ptr ds:[unk_a9b6fc]
call near ptr _ZN14CBaseModelInfo6AddRefEv
or byte ptr [esi + 014h], 2
jmp short loc_61b640
loc_61b5db:
push 8
push 018Dh
jmp short loc_61b638
loc_61b5e4:
cmp byte ptr ds:[unk_8e6b98], 1
jne short loc_61b602
test al, 1
jne short loc_61b611
mov ecx, dword ptr ds:[unk_a9b6f0]
call near ptr _ZN14CBaseModelInfo6AddRefEv
or byte ptr [esi + 014h], 1
jmp short loc_61b611
loc_61b602:
push 8
push 018Ah
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_61b611:
cmp byte ptr ds:[unk_8e6bac], 1
jne short loc_61b631
test byte ptr [esi + 014h], 2
jne short loc_61b640
mov ecx, dword ptr ds:[unk_a9b6f4]
call near ptr _ZN14CBaseModelInfo6AddRefEv
or byte ptr [esi + 014h], 2
jmp short loc_61b640
loc_61b631:
push 8
push 018Bh
loc_61b638:
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_61b640:
mov al, byte ptr [esi + 014h]
test al, 1
je short loc_61b69d
test al, 2
je short loc_61b69d
mov eax, dword ptr ds:[unk_8d2e38]
cmp eax, -1
jne short loc_61b667
push offset aGhands
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 4
mov dword ptr ds:[unk_8d2e38], eax
loc_61b667:
lea ecx, [eax + eax*4]
cmp byte ptr [ecx*4 + unk_961adc], 1
jne short loc_61b68d
test byte ptr [esi + 014h], 4
jne short loc_61b69d
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
mov al, byte ptr [esi + 014h]
add esp, 4
or al, 4
mov byte ptr [esi + 014h], al
jmp short loc_61b69d
loc_61b68d:
add eax, 063E7h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_61b69d:
test byte ptr [esi + 014h], 4
je short loc_61b6c3
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CBh
jne short loc_61b6c3
push 01A9h
mov ecx, esi
call near ptr sub_61b2f0
pop edi
pop esi
ret 4
loc_61b6c3:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
