.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __chkstk
public loc_822085
public loc_82208a
.text segment byte public use32 'CODE'
__chkstk:
cmp eax, 01000h
jae short loc_822085
neg eax
add eax, esp
add eax, 4
test dword ptr [eax], eax
xchg esp, eax
mov eax, dword ptr [eax]
push eax
ret
loc_822085:
push ecx
lea ecx, [esp + 8]
loc_82208a:
sub ecx, 01000h
sub eax, 01000h
test dword ptr [ecx], eax
cmp eax, 01000h
jae short loc_82208a
sub ecx, eax
mov eax, esp
test dword ptr [ecx], eax
mov esp, ecx
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 4]
push eax
ret
.text ends
end
