.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetSystemTimeAsFileTime@4:byte
extern _div64:near
public _time
public loc_82413d
.text segment byte public use32 'CODE'
_time:
push ebp
mov ebp, esp
push ecx
push ecx
lea eax, [ebp - 8]
push eax
call dword ptr ds:[__imp__GetSystemTimeAsFileTime@4]
mov eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
push 0
add eax, 02AC18000h
push 0989680h
adc ecx, 0FE624E21h
push ecx
push eax
call near ptr _div64
mov ecx, dword ptr [ebp + 8]
test ecx, ecx
je short loc_82413d
mov dword ptr [ecx], eax
loc_82413d:
leave
ret
.text ends
end
