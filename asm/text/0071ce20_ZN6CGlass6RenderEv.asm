.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN17CFallingGlassPane6RenderEv:near
extern _ZN6CGlass11aGlassPanesE:byte
extern _ZN6CGlass18RenderHiLightPolysEv:near
extern _ZN6CGlass20RenderShatteredPolysEv:near
extern _ZN6CGlass21RenderReflectionPolysEv:near
extern unk_b7c4ca:byte
extern unk_b7c4cc:byte
extern unk_b7c4ce:byte
extern unk_c71b18:byte
extern unk_c71b1c:byte
extern unk_c71b20:byte
extern unk_c71b24:byte
extern unk_c71b28:byte
extern unk_c71b2c:byte
extern unk_c72fa8:byte
public _ZN6CGlass6RenderEv
public loc_71cee0
public loc_71ceee
.text segment byte public use32 'CODE'
_ZN6CGlass6RenderEv:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push 0
push 8
mov dword ptr ds:[unk_c71b28], 0
mov dword ptr ds:[unk_c71b2c], 0
mov dword ptr ds:[unk_c71b20], 0400h
mov dword ptr ds:[unk_c71b24], 0800h
mov dword ptr ds:[unk_c71b18], 0600h
mov dword ptr ds:[unk_c71b1c], 0C00h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Eh
call dword ptr [edx + 020h]
movzx eax, word ptr ds:[unk_b7c4ca]
movzx ecx, word ptr ds:[unk_b7c4cc]
movzx edx, word ptr ds:[unk_b7c4ce]
or eax, 0FFFFFF00h
shl eax, 8
or eax, ecx
shl eax, 8
or eax, edx
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 0Fh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
add esp, 038h
mov esi, offset _ZN6CGlass11aGlassPanesE
loc_71cee0:
mov al, byte ptr [esi + 06Dh]
test al, al
je short loc_71ceee
mov ecx, esi
call near ptr _ZN17CFallingGlassPane6RenderEv
loc_71ceee:
add esi, 070h
cmp esi, offset unk_c72fa8
jl short loc_71cee0
call near ptr _ZN6CGlass18RenderHiLightPolysEv
call near ptr _ZN6CGlass20RenderShatteredPolysEv
call near ptr _ZN6CGlass21RenderReflectionPolysEv
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [edx + 020h]
add esp, 028h
pop esi
ret
db 090h,090h,090h
.text ends
end
