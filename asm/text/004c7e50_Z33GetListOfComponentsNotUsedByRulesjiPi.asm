.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
public _Z33GetListOfComponentsNotUsedByRulesjiPi
public loc_4c7ec4
public loc_4c7ed3
public loc_4c7edf
public loc_4c7eee
public loc_4c7efd
public loc_4c7f23
public loc_4c7f32
public loc_4c7f41
public loc_4c7f4e
public loc_4c7f60
public loc_4c7f6c
public loc_4c7f71
.text segment byte public use32 'CODE'
_Z33GetListOfComponentsNotUsedByRulesjiPi:
sub esp, 018h
mov edx, dword ptr [esp + 01Ch]
push ebx
mov bx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
push ebp
mov ecx, edx
push esi
xor eax, eax
shr ecx, 0Ch
mov ebp, 0Fh
and ecx, ebp
push edi
mov di, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], 1
mov dword ptr [esp + 018h], 2
mov dword ptr [esp + 01Ch], 3
mov dword ptr [esp + 020h], 4
mov dword ptr [esp + 024h], 5
je short loc_4c7efd
mov esi, ecx
sub esi, 2
jne short loc_4c7ec4
cmp di, 010h
je short loc_4c7ec4
cmp bx, 010h
je short loc_4c7ec4
cmp di, 8
je short loc_4c7ec4
cmp bx, 8
jne short loc_4c7efd
loc_4c7ec4:
cmp ecx, 4
jne short loc_4c7ed3
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 018h
ret
loc_4c7ed3:
mov ecx, edx
and ecx, ebp
cmp ecx, ebp
je short loc_4c7edf
mov dword ptr [esp + ecx*4 + 010h], ebp
loc_4c7edf:
mov ecx, edx
shr ecx, 4
and ecx, ebp
cmp ecx, ebp
je short loc_4c7eee
mov dword ptr [esp + ecx*4 + 010h], ebp
loc_4c7eee:
mov ecx, edx
shr ecx, 8
and ecx, ebp
cmp ecx, ebp
je short loc_4c7efd
mov dword ptr [esp + ecx*4 + 010h], ebp
loc_4c7efd:
mov ecx, edx
shr ecx, 01Ch
test ecx, ecx
je short loc_4c7f4e
sub ecx, 2
jne short loc_4c7f23
cmp di, 010h
je short loc_4c7f23
cmp bx, 010h
je short loc_4c7f23
cmp di, 8
je short loc_4c7f23
cmp bx, 8
jne short loc_4c7f4e
loc_4c7f23:
mov ecx, edx
shr ecx, 010h
and ecx, ebp
cmp ecx, ebp
je short loc_4c7f32
mov dword ptr [esp + ecx*4 + 010h], ebp
loc_4c7f32:
mov ecx, edx
shr ecx, 014h
and ecx, ebp
cmp ecx, ebp
je short loc_4c7f41
mov dword ptr [esp + ecx*4 + 010h], ebp
loc_4c7f41:
shr edx, 018h
and edx, ebp
cmp edx, ebp
je short loc_4c7f4e
mov dword ptr [esp + edx*4 + 010h], ebp
loc_4c7f4e:
mov esi, dword ptr [esp + 030h]
xor ecx, ecx
test esi, esi
jle short loc_4c7f71
mov edx, dword ptr [esp + 034h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4c7f60:
cmp dword ptr [esp + ecx*4 + 010h], ebp
je short loc_4c7f6c
mov dword ptr [edx], ecx
add edx, 4
inc eax
loc_4c7f6c:
inc ecx
cmp ecx, esi
jl short loc_4c7f60
loc_4c7f71:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
