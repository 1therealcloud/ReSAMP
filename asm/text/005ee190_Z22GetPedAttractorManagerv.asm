.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CPedAttractorManagerC2Ev:near
extern _Znwj:near
extern _eh_handler_5ee190:near
extern unk_c09840:byte
public _Z22GetPedAttractorManagerv
public loc_5ee1e7
public loc_5ee1ee
.text segment byte public use32 'CODE'
_Z22GetPedAttractorManagerv:
push -1
push offset _eh_handler_5ee190
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr ds:[unk_c09840]
test eax, eax
jne short loc_5ee1ee
push 0A0h
call near ptr _Znwj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_5ee1e7
mov ecx, eax
call near ptr _ZN20CPedAttractorManagerC2Ev
mov dword ptr ds:[unk_c09840], eax
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_5ee1e7:
xor eax, eax
mov dword ptr ds:[unk_c09840], eax
loc_5ee1ee:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
