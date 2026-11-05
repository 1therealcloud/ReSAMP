.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_785f11:near
extern sub_787995:near
extern sub_78cb70:near
extern sub_78d3f8:near
extern sub_78d961:near
extern sub_78ed33:near
extern sub_78fa8a:near
extern sub_78fc58:near
extern sub_79142a:near
extern sub_791936:near
extern sub_791bfb:near
public sub_791f82
public loc_791f8d
public loc_791fa9
public loc_791fb0
public loc_792041
public loc_79206f
.text segment byte public use32 'CODE'
sub_791f82:
push esi
mov esi, ecx
xor ecx, ecx
cmp dword ptr [esi + 8], ecx
jbe short loc_791fb0
push edi
loc_791f8d:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [eax]
mov edi, dword ptr [esi + 010h]
mov edx, dword ptr [edi + edx*4]
test byte ptr [edx + 4], 020h
jne short loc_791fa9
or dword ptr [eax + 8], 0FFFFFFFFh
or dword ptr [eax + 0Ch], 0FFFFFFFFh
loc_791fa9:
inc ecx
cmp ecx, dword ptr [esi + 8]
jb short loc_791f8d
pop edi
loc_791fb0:
mov ecx, esi
call near ptr sub_785f11
test eax, eax
jl near ptr loc_79206f
mov ecx, esi
call near ptr sub_78cb70
test eax, eax
jl near ptr loc_79206f
mov ecx, esi
call near ptr sub_787995
test eax, eax
jl near ptr loc_79206f
mov ecx, esi
call near ptr sub_78d3f8
test eax, eax
jl near ptr loc_79206f
mov ecx, esi
call near ptr sub_785f11
test eax, eax
jl short loc_79206f
mov ecx, esi
call near ptr sub_78d961
test eax, eax
jl short loc_79206f
mov ecx, esi
call near ptr sub_78ed33
test eax, eax
jl short loc_79206f
mov ecx, esi
call near ptr sub_79142a
test eax, eax
jl short loc_79206f
test byte ptr [esi + 034h], 8
mov dword ptr [esi + 040h], 1
jne short loc_792041
mov ecx, esi
call near ptr sub_78fa8a
test eax, eax
jl short loc_79206f
test byte ptr [esi + 034h], 8
jne short loc_792041
mov ecx, esi
call near ptr sub_791936
test eax, eax
jl short loc_79206f
loc_792041:
mov ecx, esi
call near ptr sub_785f11
test eax, eax
jl short loc_79206f
mov ecx, esi
call near ptr sub_78cb70
test eax, eax
jl short loc_79206f
mov ecx, esi
call near ptr sub_791bfb
test eax, eax
jl short loc_79206f
mov ecx, esi
call near ptr sub_78fc58
test eax, eax
jl short loc_79206f
xor eax, eax
loc_79206f:
pop esi
ret
.text ends
end
