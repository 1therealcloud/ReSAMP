.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _BackBufferFormats:byte
extern _DisplayModes:byte
extern _NumDisplayModes:byte
extern _RwEngineInstance:byte
extern __RwD3DAdapterIndex:byte
extern __RwDirect3DObject:byte
extern unk_884794:byte
extern unk_c9bee0:byte
public _D3D9CreateDisplayModesList
public loc_7f7577
public loc_7f758d
public loc_7f75c5
public loc_7f75d4
public loc_7f75da
public loc_7f75e3
public loc_7f7615
public loc_7f7652
public loc_7f7666
public loc_7f7670
public loc_7f7674
public loc_7f768c
public loc_7f76a5
public loc_7f76ab
public loc_7f76c4
public loc_7f7703
public loc_7f770c
public loc_7f7714
.text segment byte public use32 'CODE'
_D3D9CreateDisplayModesList:
mov ecx, dword ptr ds:[_DisplayModes]
sub esp, 0Ch
mov eax, dword ptr ds:[unk_c9bee0]
push ebx
push ebp
push esi
xor esi, esi
push edi
cmp ecx, esi
push 01040411h
je short loc_7f7577
lea eax, [eax + eax*4 + 5]
shl eax, 2
push eax
push ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
call dword ptr [ecx + 013Ch]
add esp, 0Ch
jmp short loc_7f758d
loc_7f7577:
lea edx, [eax + eax*4 + 5]
mov eax, dword ptr ds:[_RwEngineInstance]
shl edx, 2
push edx
call dword ptr [eax + 0134h]
add esp, 8
loc_7f758d:
mov ecx, dword ptr ds:[__RwDirect3DObject]
mov dword ptr ds:[_DisplayModes], eax
push eax
mov eax, dword ptr ds:[__RwD3DAdapterIndex]
mov edx, dword ptr [ecx]
push eax
push ecx
call dword ptr [edx + 020h]
mov ecx, dword ptr ds:[_DisplayModes]
mov eax, dword ptr [ecx + 0Ch]
add eax, -015h
cmp eax, 0Eh
db 077h,01Eh ; ja 0x7f75d4
xor edx, edx
db 08Ah,090h ; mov dl, byte ptr [eax + 0x7f7714]
dd offset loc_7f7714
db 0FFh,024h,095h,0Ch,077h,07Fh,00h ; jmp dword ptr [edx*4 + 0x7f770c]
loc_7f75c5:
mov dword ptr [ecx + 010h], esi
mov dword ptr ds:[_NumDisplayModes], 1
jmp short loc_7f75da
loc_7f75d4:
mov dword ptr ds:[_NumDisplayModes], esi
loc_7f75da:
mov esi, offset _BackBufferFormats
mov dword ptr [esp + 010h], esi
loc_7f75e3:
mov edx, dword ptr [esi]
mov eax, dword ptr ds:[__RwDirect3DObject]
push edx
mov edx, dword ptr ds:[__RwD3DAdapterIndex]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 018h]
mov edi, dword ptr ds:[_DisplayModes]
xor edx, edx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 014h], edx
test eax, eax
mov eax, dword ptr ds:[_NumDisplayModes]
jle near ptr loc_7f76c4
loc_7f7615:
mov ecx, dword ptr ds:[__RwDirect3DObject]
lea eax, [eax + eax*4]
mov ebx, dword ptr [ecx]
lea eax, [edi + eax*4]
push eax
mov eax, dword ptr ds:[__RwD3DAdapterIndex]
push edx
mov edx, dword ptr [esi]
push edx
push eax
push ecx
call dword ptr [ebx + 01Ch]
mov eax, dword ptr ds:[_NumDisplayModes]
mov edi, dword ptr ds:[_DisplayModes]
mov ecx, 1
cmp eax, ecx
jle short loc_7f7674
lea edx, [eax + eax*4]
mov ebx, dword ptr [edi + edx*4]
lea esi, [edi + edx*4]
lea edx, [edi + 020h]
loc_7f7652:
cmp ebx, dword ptr [edx - 0Ch]
jne short loc_7f7666
mov ebp, dword ptr [esi + 4]
cmp ebp, dword ptr [edx - 8]
jne short loc_7f7666
mov ebp, dword ptr [esi + 0Ch]
cmp ebp, dword ptr [edx]
je short loc_7f7670
loc_7f7666:
inc ecx
add edx, 014h
cmp ecx, eax
jl short loc_7f7652
jmp short loc_7f7674
loc_7f7670:
cmp ecx, eax
jl short loc_7f768c
loc_7f7674:
lea eax, [eax + eax*4]
mov dword ptr [edi + eax*4 + 010h], 1
mov eax, dword ptr ds:[_NumDisplayModes]
inc eax
mov dword ptr ds:[_NumDisplayModes], eax
jmp short loc_7f76a5
loc_7f768c:
mov esi, dword ptr [esi + 8]
lea ecx, [ecx + ecx*4]
mov edx, dword ptr [edi + ecx*4 + 8]
lea ecx, [edi + ecx*4 + 8]
cmp edx, esi
jae short loc_7f76ab
mov dword ptr [ecx], esi
mov eax, dword ptr ds:[_NumDisplayModes]
loc_7f76a5:
mov edi, dword ptr ds:[_DisplayModes]
loc_7f76ab:
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 010h]
inc edx
cmp edx, ecx
mov dword ptr [esp + 014h], edx
jl near ptr loc_7f7615
loc_7f76c4:
add esi, 4
cmp esi, offset unk_884794
mov dword ptr [esp + 010h], esi
jl near ptr loc_7f75e3
mov edx, dword ptr ds:[unk_c9bee0]
inc edx
cmp eax, edx
jge short loc_7f7703
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [eax + eax*4]
shl eax, 2
push 01040411h
push eax
push edi
call dword ptr [ecx + 013Ch]
add esp, 0Ch
mov dword ptr ds:[_DisplayModes], eax
loc_7f7703:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h
loc_7f770c:
dd offset loc_7f75c5
db 0D4h,075h,07Fh,00h
loc_7f7714:
db 00h,00h,00h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
