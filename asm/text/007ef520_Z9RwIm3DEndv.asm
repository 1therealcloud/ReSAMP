.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9c078:byte
public _Z9RwIm3DEndv
public loc_7ef539
.text segment byte public use32 'CODE'
_Z9RwIm3DEndv:
mov edx, dword ptr ds:[unk_c9c078]
push esi
mov esi, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [edx + esi*1 + 03Ch]
test eax, eax
jne short loc_7ef539
xor eax, eax
pop esi
ret
loc_7ef539:
push edi
mov ecx, 0Fh
xor eax, eax
lea edi, [edx + esi*1 + 038h]
rep stosd
pop edi
mov eax, 1
pop esi
ret
db 090h
.text ends
end
