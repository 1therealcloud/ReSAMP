.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPickups11NumMessagesE:byte
extern _ZN8CPickups17aPickUpsCollectedE:byte
extern _ZN8CPickups18DisplayHelpMessageE:byte
extern _ZN8CPickups20CollectedPickUpIndexE:byte
extern unk_9788da:byte
extern unk_97d65a:byte
public _ZN8CPickups4InitEv
public loc_454a80
.text segment byte public use32 'CODE'
_ZN8CPickups4InitEv:
xor edx, edx
mov word ptr ds:[_ZN8CPickups11NumMessagesE], dx
mov eax, offset unk_9788da
mov edi, edi
loc_454a80:
mov byte ptr [eax + 2], dl
mov word ptr [eax], 1
mov dword ptr [eax - 016h], edx
add eax, 020h
cmp eax, offset unk_97d65a
jl short loc_454a80
push edi
mov ecx, 014h
xor eax, eax
mov edi, offset _ZN8CPickups17aPickUpsCollectedE
rep stosd
mov word ptr ds:[_ZN8CPickups20CollectedPickUpIndexE], dx
mov byte ptr ds:[_ZN8CPickups18DisplayHelpMessageE], 0Ah
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
