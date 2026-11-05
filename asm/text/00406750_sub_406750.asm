.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CreateFileA@28:byte
extern __imp__SetLastError@4:byte
extern _openStreamCount:byte
extern _streamCreateFlags:byte
extern _streamHandles:byte
extern _streamNames:byte
public _sub_406750
public loc_406770
public loc_40679b
public loc_4067ab
.text segment byte public use32 'CODE'
_sub_406750:
mov eax, dword ptr ds:[_openStreamCount]
push edi
xor edi, edi
test eax, eax
jle short loc_4067ab
push ebx
mov ebx, dword ptr ds:[__imp__CreateFileA@28]
push ebp
mov ebp, dword ptr ds:[__imp__SetLastError@4]
push esi
mov esi, offset _streamNames
loc_406770:
push 0
call ebp
cmp byte ptr [esi], 0
je short loc_40679b
mov eax, dword ptr ds:[_streamCreateFlags]
push 0
or eax, 010000001h
push eax
push 3
push 0
push 1
push 080000000h
push esi
call ebx
mov dword ptr [edi*4 + _streamHandles], eax
loc_40679b:
mov eax, dword ptr ds:[_openStreamCount]
inc edi
add esi, 040h
cmp edi, eax
jl short loc_406770
pop esi
pop ebp
pop ebx
loc_4067ab:
pop edi
ret
db 090h,090h,090h
.text ends
end
