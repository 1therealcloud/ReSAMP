.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_552160
public loc_552172
public loc_552176
public loc_552186
public loc_55218c
.text segment byte public use32 'CODE'
_sub_552160:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx]
cmp eax, ecx
jne short loc_552172
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx], eax
ret 4
loc_552172:
test eax, eax
je short loc_55218c
loc_552176:
mov edx, dword ptr [eax + 4]
cmp edx, ecx
je short loc_552186
mov eax, edx
test eax, eax
jne short loc_552176
ret 4
loc_552186:
mov ecx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], ecx
loc_55218c:
ret 4
db 090h
.text ends
end
