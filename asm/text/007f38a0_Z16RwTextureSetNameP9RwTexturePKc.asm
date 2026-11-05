.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _Z16RwTextureSetNameP9RwTexturePKc
public loc_7f3906
.text segment byte public use32 'CODE'
_Z16RwTextureSetNameP9RwTexturePKc:
sub esp, 8
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esp + 014h]
push 020h
push esi
lea eax, [edi + 010h]
push eax
call dword ptr [ecx + 0FCh]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0120h]
add esp, 010h
cmp eax, 020h
jb short loc_7f3906
movsx eax, byte ptr [esi + 01Fh]
push eax
push 01Fh
push 020h
push esi
push 08000001Eh
mov dword ptr [esp + 01Ch], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 018h
mov byte ptr [edi + 02Fh], 0
loc_7f3906:
mov eax, edi
pop edi
pop esi
add esp, 8
ret
db 090h,090h
.text ends
end
