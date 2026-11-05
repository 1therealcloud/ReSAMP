.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9a65c:byte
public _RwImageSetPath
public loc_802f10
public loc_802f3a
.text segment byte public use32 'CODE'
_RwImageSetPath:
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
push ebx
call dword ptr [eax + 0120h]
mov edx, dword ptr ds:[unk_c9a65c]
mov esi, eax
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 4
inc esi
cmp esi, dword ptr [edx + eax*1 + 8]
jle short loc_802f3a
mov ecx, dword ptr [edx + eax*1 + 4]
push 01040406h
push esi
push ecx
call dword ptr [eax + 013Ch]
add esp, 0Ch
test eax, eax
jne short loc_802f10
push esi
push 080000013h
mov dword ptr [esp + 010h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 010h]
mov dword ptr [esp + 014h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop esi
pop ebx
add esp, 8
ret
loc_802f10:
mov ecx, dword ptr ds:[unk_c9a65c]
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + edx*1 + 4], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
mov dword ptr [ecx + eax*1 + 8], esi
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
loc_802f3a:
push edi
mov edi, dword ptr [edx + eax*1 + 4]
mov ecx, esi
mov esi, ebx
mov edx, ecx
mov eax, ebx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
