.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13MakeUpperCasePc:near
extern strncpy:near
extern unk_9691c8:byte
extern unk_969360:byte
extern unk_969368:byte
extern unk_969370:byte
extern unk_969380:byte
extern unk_969384:byte
extern unk_969388:byte
public _ZN14CConversations21SetUpConversationNodeEPcS0_S0_iii
public loc_43a8e6
public loc_43a8f8
public loc_43a93a
.text segment byte public use32 'CODE'
_ZN14CConversations21SetUpConversationNodeEPcS0_S0_iii:
mov ecx, dword ptr ds:[unk_9691c8]
mov eax, dword ptr [esp + 4]
imul ecx, ecx, 02Ch
push 6
push eax
add ecx, offset unk_969360
push ecx
call near ptr strncpy
mov edx, dword ptr ds:[unk_9691c8]
imul edx, edx, 02Ch
add edx, offset unk_969360
push edx
call near ptr _Z13MakeUpperCasePc
mov eax, dword ptr ds:[unk_9691c8]
mov ecx, dword ptr [esp + 020h]
imul eax, eax, 02Ch
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + unk_969380], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + unk_969384], edx
mov dword ptr [eax + unk_969388], ecx
mov ecx, dword ptr [esp + 018h]
add esp, 010h
test ecx, ecx
je short loc_43a8e6
push 6
push ecx
lea edx, [eax + unk_969368]
push edx
call near ptr strncpy
add esp, 0Ch
jmp short loc_43a8f8
loc_43a8e6:
lea eax, [eax + unk_969368]
push eax
mov byte ptr [eax], 0
call near ptr _Z13MakeUpperCasePc
add esp, 4
loc_43a8f8:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_43a93a
push 6
push eax
mov eax, dword ptr ds:[unk_9691c8]
imul eax, eax, 02Ch
add eax, offset unk_969370
push eax
call near ptr strncpy
mov ecx, dword ptr ds:[unk_9691c8]
imul ecx, ecx, 02Ch
add ecx, offset unk_969370
push ecx
call near ptr _Z13MakeUpperCasePc
mov eax, dword ptr ds:[unk_9691c8]
add esp, 010h
inc eax
mov dword ptr ds:[unk_9691c8], eax
ret
loc_43a93a:
mov eax, dword ptr ds:[unk_9691c8]
mov edx, eax
imul edx, edx, 02Ch
inc eax
mov byte ptr [edx + unk_969370], 0
mov dword ptr ds:[unk_9691c8], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
