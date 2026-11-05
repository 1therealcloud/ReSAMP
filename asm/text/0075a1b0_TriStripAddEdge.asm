.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _TriStripAddEdge
public loc_75a1c7
public loc_75a1d9
public loc_75a1e0
public loc_75a21f
.text segment byte public use32 'CODE'
_TriStripAddEdge:
push ebx
mov bx, word ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov di, word ptr [esp + 01Ch]
mov eax, dword ptr [esi]
test eax, eax
je short loc_75a1e0
loc_75a1c7:
cmp bx, word ptr [eax + 2]
jne short loc_75a1d9
cmp di, word ptr [eax]
jne short loc_75a1d9
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_75a21f
loc_75a1d9:
mov eax, dword ptr [eax + 0Ch]
test eax, eax
jne short loc_75a1c7
loc_75a1e0:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 030502h
push edx
call dword ptr [eax + 0144h]
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 028h]
mov word ptr [eax], bx
mov word ptr [eax + 2], di
mov ecx, dword ptr [ecx + edx*4]
mov dword ptr [eax + 8], 0
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [esi]
add esp, 8
mov dword ptr [eax + 0Ch], edx
mov dword ptr [esi], eax
pop edi
pop esi
pop ebx
ret
loc_75a21f:
mov ecx, dword ptr [eax + 4]
mov esi, dword ptr [esp + 020h]
pop edi
mov dl, byte ptr [ecx + 020h]
inc dl
mov byte ptr [ecx + 020h], dl
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [edx + esi*4]
mov bl, byte ptr [ecx + 020h]
inc bl
mov byte ptr [ecx + 020h], bl
mov ecx, dword ptr [edx + esi*4]
pop esi
mov dword ptr [eax + 8], ecx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
