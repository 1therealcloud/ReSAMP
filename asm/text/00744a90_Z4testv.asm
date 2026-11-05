.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern aThisIsATest:byte
extern unk_872eb4:byte
extern unk_872eb8:byte
extern unk_872ebc:byte
extern unk_872ebe:byte
public _Z4testv
.text segment byte public use32 'CODE'
_Z4testv:
sub esp, 010h
mov eax, dword ptr ds:[aThisIsATest]
mov edx, dword ptr ds:[unk_872eb8]
mov ecx, dword ptr ds:[unk_872eb4]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov ax, word ptr ds:[unk_872ebc]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 4], ecx
mov cl, byte ptr ds:[unk_872ebe]
db 08Dh,054h,024h,00h ; lea edx, [esp]
mov word ptr [esp + 0Ch], ax
mov eax, dword ptr ds:[_RwEngineInstance]
push offset aThisIsATest
push edx
mov byte ptr [esp + 016h], cl
call dword ptr [eax + 0114h]
add esp, 018h
ret
db 090h,090h
.text ends
end
