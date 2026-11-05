.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _strcmp:near
public ?TypeMatch@@YAHPBU_s_HandlerType@@PBU_s_CatchableType@@PBU_s_ThrowInfo@@@Z
public loc_826f53
public loc_826f5d
public loc_826f6c
public loc_826f75
public loc_826f78
.text segment byte public use32 'CODE'
?TypeMatch@@YAHPBU_s_HandlerType@@PBU_s_CatchableType@@PBU_s_ThrowInfo@@@Z:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_826f78
lea edx, [eax + 8]
cmp byte ptr [edx], 0
je short loc_826f78
mov ecx, dword ptr [edi + 4]
cmp eax, ecx
je short loc_826f53
add ecx, 8
push ecx
push edx
call near ptr _strcmp
test eax, eax
pop ecx
pop ecx
jne short loc_826f75
loc_826f53:
test byte ptr [edi], 2
je short loc_826f5d
test byte ptr [esi], 8
je short loc_826f75
loc_826f5d:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax]
test al, 1
je short loc_826f6c
test byte ptr [esi], 1
je short loc_826f75
loc_826f6c:
test al, 2
je short loc_826f78
test byte ptr [esi], 2
jne short loc_826f78
loc_826f75:
xor eax, eax
ret
loc_826f78:
xor eax, eax
inc eax
ret
.text ends
end
