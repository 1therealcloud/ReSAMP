.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK19CEventScriptCommand16GetEventPriorityEv
public loc_4b0b31
public loc_4b0b4d
public loc_4b0b7a
public loc_4b0b81
public loc_4b0b95
public loc_4b0b9a
.text segment byte public use32 'CODE'
_ZNK19CEventScriptCommand16GetEventPriorityEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 014h]
test al, al
je short loc_4b0b31
mov eax, 04Bh
pop esi
ret
loc_4b0b31:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_4b0b95
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0191h
jne short loc_4b0b4d
mov ecx, dword ptr [esi + 010h]
test byte ptr [ecx + 0Ch], 2
jne short loc_4b0b7a
loc_4b0b4d:
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0D4h
je short loc_4b0b7a
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0518h
je short loc_4b0b7a
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0640h
jne short loc_4b0b81
loc_4b0b7a:
mov eax, 047h
pop esi
ret
loc_4b0b81:
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0D9h
mov eax, 047h
je short loc_4b0b9a
loc_4b0b95:
mov eax, 035h
loc_4b0b9a:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
