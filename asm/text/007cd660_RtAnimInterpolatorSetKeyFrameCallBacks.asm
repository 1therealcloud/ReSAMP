.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c97900:byte
extern unk_c9b920:byte
public _RtAnimInterpolatorSetKeyFrameCallBacks
public loc_7cd679
public loc_7cd685
public loc_7cd6ac
public loc_7cd6c0
.text segment byte public use32 'CODE'
_RtAnimInterpolatorSetKeyFrameCallBacks:
mov edx, dword ptr ds:[unk_c97900]
sub esp, 8
xor eax, eax
push esi
test edx, edx
jle short loc_7cd685
mov esi, dword ptr [esp + 014h]
mov ecx, offset unk_c9b920
loc_7cd679:
cmp dword ptr [ecx], esi
je short loc_7cd6ac
inc eax
add ecx, 030h
cmp eax, edx
jl short loc_7cd679
loc_7cd685:
push 2
mov dword ptr [esp + 8], 01B7h
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 0Ch], eax
lea eax, [esp + 8]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop esi
add esp, 8
ret
loc_7cd6ac:
lea eax, [eax + eax*2]
shl eax, 4
add eax, offset unk_c9b920
test eax, eax
jne short loc_7cd6c0
pop esi
add esp, 8
ret
loc_7cd6c0:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [eax + 0Ch]
pop esi
mov dword ptr [ecx + 03Ch], edx
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx + 040h], edx
mov edx, dword ptr [eax + 014h]
mov dword ptr [ecx + 044h], edx
mov eax, dword ptr [eax + 018h]
mov dword ptr [ecx + 048h], eax
mov eax, 1
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
