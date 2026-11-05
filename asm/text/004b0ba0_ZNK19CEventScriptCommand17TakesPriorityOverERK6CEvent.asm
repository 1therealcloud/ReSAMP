.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK19CEventScriptCommand17TakesPriorityOverERK6CEvent
public loc_4b0bbb
public loc_4b0bc2
public loc_4b0bd5
.text segment byte public use32 'CODE'
_ZNK19CEventScriptCommand17TakesPriorityOverERK6CEvent:
push esi
mov esi, ecx
mov al, byte ptr [esi + 014h]
test al, al
push edi
mov edi, dword ptr [esp + 0Ch]
je short loc_4b0bd5
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 0Ah
jne short loc_4b0bc2
loc_4b0bbb:
pop edi
mov al, 1
pop esi
ret 4
loc_4b0bc2:
mov al, byte ptr [esi + 014h]
test al, al
je short loc_4b0bd5
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 9
je short loc_4b0bbb
loc_4b0bd5:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
mov edx, dword ptr [esi]
mov ecx, esi
mov edi, eax
call dword ptr [edx + 8]
xor ecx, ecx
cmp eax, edi
setge cl
pop edi
mov al, cl
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
