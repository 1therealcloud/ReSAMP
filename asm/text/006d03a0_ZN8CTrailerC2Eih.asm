.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobileC2Eihh:near
extern _ZN8CTrailer20SetupSuspensionLinesEv:near
extern _ZTV8CTrailer:byte
extern _eh_handler_6d03a0:near
public _ZN8CTrailerC2Eih
public loc_6d0415
public loc_6d041f
.text segment byte public use32 'CODE'
_ZN8CTrailerC2Eih:
push -1
push offset _eh_handler_6d03a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 018h]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 018h]
push 0
push eax
push ecx
mov ecx, esi
mov dword ptr [esp + 010h], esi
call near ptr _ZN11CAutomobileC2Eihh
mov eax, 03F800000h
mov dword ptr [esi + 09E0h], eax
mov dword ptr [esi + 09E4h], eax
mov dword ptr [esi + 09ECh], eax
mov dword ptr [esi + 09F0h], eax
mov ax, word ptr [esi + 022h]
cmp ax, 025Eh
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset _ZTV8CTrailer
mov dword ptr [esi + 0594h], 0Bh
je short loc_6d0415
cmp ax, 025Fh
jne short loc_6d041f
loc_6d0415:
mov dword ptr [esi + 09ECh], 0C47A0000h
loc_6d041f:
mov ecx, esi
call near ptr _ZN8CTrailer20SetupSuspensionLinesEv
mov dl, byte ptr [esi + 036h]
mov ecx, dword ptr [esp + 8]
and dl, 7
or dl, 020h
mov byte ptr [esi + 036h], dl
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
