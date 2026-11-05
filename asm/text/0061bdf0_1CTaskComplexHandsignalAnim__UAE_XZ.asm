.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexHandsignalAnim@@6B@:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
extern _eh_handler_61bdf0:near
extern unk_8d2e38:byte
extern unk_a9b6f0:byte
extern unk_a9b6f4:byte
extern unk_a9b6f8:byte
extern unk_a9b6fc:byte
public ??1CTaskComplexHandsignalAnim@@UAE@XZ
public loc_61be32
public loc_61be37
public loc_61be4e
public loc_61be53
public loc_61be67
public loc_61be85
public loc_61be9c
public loc_61be9e
public loc_61bec6
public loc_61bec9
.text segment byte public use32 'CODE'
??1CTaskComplexHandsignalAnim@@UAE@XZ:
push -1
push offset _eh_handler_61bdf0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset ??_7CTaskComplexHandsignalAnim@@6B@
mov al, byte ptr [esi + 014h]
test al, 1
mov dword ptr [esp + 010h], 0
je short loc_61be37
test al, 8
mov ecx, dword ptr ds:[unk_a9b6f8]
jne short loc_61be32
mov ecx, dword ptr ds:[unk_a9b6f0]
loc_61be32:
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
loc_61be37:
mov al, byte ptr [esi + 014h]
test al, 2
je short loc_61be53
test al, 8
mov ecx, dword ptr ds:[unk_a9b6fc]
jne short loc_61be4e
mov ecx, dword ptr ds:[unk_a9b6f4]
loc_61be4e:
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
loc_61be53:
mov al, byte ptr [esi + 014h]
test al, 4
je short loc_61be67
mov eax, dword ptr ds:[unk_8d2e38]
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
jmp short loc_61bec6
loc_61be67:
test al, 8
je short loc_61be85
mov ecx, dword ptr ds:[unk_a9b6f8]
cmp word ptr [ecx + 8], 0
je short loc_61be9e
mov edx, dword ptr ds:[unk_a9b6fc]
cmp word ptr [edx + 8], 0
jmp short loc_61be9c
loc_61be85:
mov eax, dword ptr ds:[unk_a9b6f0]
cmp word ptr [eax + 8], 0
je short loc_61be9e
mov ecx, dword ptr ds:[unk_a9b6f4]
cmp word ptr [ecx + 8], 0
loc_61be9c:
jne short loc_61bec9
loc_61be9e:
mov ecx, dword ptr ds:[unk_8d2e38]
cmp ecx, -1
je short loc_61bec9
mov eax, ecx
shl eax, 5
add eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
cmp word ptr [eax + 012h], 0
jne short loc_61bec9
add ecx, 063E7h
push ecx
call near ptr _ZN10CStreaming11RemoveModelEi
loc_61bec6:
add esp, 4
loc_61bec9:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
