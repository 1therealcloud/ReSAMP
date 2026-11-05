.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _Znaj:near
extern __vector_constructor:near
extern _eh_handler_5b9690:near
extern _printf:near
extern aInitialisedSou:byte
extern dummy_4D8810:near
extern dummy_5B9330:near
extern nullsub_23:near
extern sub_5b9340:near
public _ZN15CAESoundManager10InitialiseEv
public loc_5b96c7
public loc_5b96df
public loc_5b96f1
public loc_5b972f
public loc_5b9731
public loc_5b9770
public loc_5b9790
public loc_5b97a7
.text segment byte public use32 'CODE'
_ZN15CAESoundManager10InitialiseEv:
push -1
push offset _eh_handler_5b9690
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, offset AEAudioHardware
call near ptr dummy_4D8810
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jbe short loc_5b96df
cmp ax, 012Ch
movzx eax, ax
jb short loc_5b96c7
mov eax, 012Ch
loc_5b96c7:
push eax
mov ecx, offset AEAudioHardware
mov word ptr [esi], ax
call near ptr sub_5b9340
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov word ptr [esi + 2], ax
jne short loc_5b96f1
loc_5b96df:
xor al, al
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_5b96f1:
push ebx
push edi
movzx edi, word ptr [esi]
lea eax, [edi + edi*1 + 4]
push eax
call near ptr _Znaj
add esp, 4
mov dword ptr [esp + 0Ch], eax
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 018h], ebx
je short loc_5b972f
push ebp
push offset nullsub_23
push offset dummy_5B9330
push edi
lea ebp, [eax + 4]
push 2
push ebp
mov dword ptr [eax], edi
call near ptr __vector_constructor
mov eax, ebp
pop ebp
jmp short loc_5b9731
loc_5b972f:
xor eax, eax
loc_5b9731:
movzx ecx, word ptr [esi]
shl ecx, 1
push ecx
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
mov dword ptr [esi + 087F4h], eax
call near ptr _Znaj
movzx edx, word ptr [esi]
shl edx, 1
push edx
mov dword ptr [esi + 087F8h], eax
call near ptr _Znaj
mov dword ptr [esi + 087FCh], eax
add esp, 8
lea eax, [esi + 062h]
mov ecx, 012Ch
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5b9770:
mov word ptr [eax - 6], bx
mov word ptr [eax], bx
add eax, 074h
dec ecx
jne short loc_5b9770
xor ecx, ecx
cmp word ptr [esi], bx
jbe short loc_5b97a7
xor eax, eax
jmp short loc_5b9790
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5b9790:
mov edx, dword ptr [esi + 087F4h]
inc ecx
mov word ptr [edx + eax*2], 0FFFFh
movzx edx, word ptr [esi]
movsx eax, cx
cmp eax, edx
jl short loc_5b9790
loc_5b97a7:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push offset aInitialisedSou
mov dword ptr [esi + 08CB0h], eax
mov byte ptr [esi + 08CB4h], bl
mov dword ptr [esi + 08CB8h], ebx
mov byte ptr [esi + 08CB5h], bl
call near ptr _printf
mov ecx, dword ptr [esp + 014h]
add esp, 4
pop edi
pop ebx
mov al, 1
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
