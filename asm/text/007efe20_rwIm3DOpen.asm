.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rwIm3DCreatePlatformRenderPipelines:near
extern __rwIm3DCreatePlatformTransformPipeline:near
extern __rwIm3DDestroyPlatformRenderPipelines:near
extern __rwIm3DDestroyPlatformTransformPipeline:near
extern unk_c97968:byte
extern unk_c9c078:byte
extern unk_c9c07c:byte
public __rwIm3DOpen
public loc_7efe8b
.text segment byte public use32 'CODE'
__rwIm3DOpen:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
mov dword ptr ds:[unk_c9c078], eax
lea edi, [ecx + eax*1]
mov eax, dword ptr ds:[unk_c9c07c]
inc eax
mov ecx, 01Dh
mov dword ptr ds:[unk_c9c07c], eax
xor eax, eax
mov dword ptr ds:[unk_c97968], edi
rep stosd
mov edx, dword ptr ds:[unk_c9c078]
mov eax, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax + edx*1 + 01Ch]
push ecx
call near ptr __rwIm3DCreatePlatformTransformPipeline
add esp, 4
test eax, eax
pop edi
je short loc_7efe8b
mov edx, dword ptr ds:[unk_c9c078]
mov eax, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax + edx*1 + 020h]
push ecx
call near ptr __rwIm3DCreatePlatformRenderPipelines
add esp, 4
test eax, eax
je short loc_7efe8b
mov eax, dword ptr [esp + 4]
ret
loc_7efe8b:
mov edx, dword ptr ds:[unk_c9c078]
mov eax, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax + edx*1 + 020h]
push ecx
call near ptr __rwIm3DDestroyPlatformRenderPipelines
mov edx, dword ptr ds:[unk_c9c078]
mov eax, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax + edx*1 + 01Ch]
push ecx
call near ptr __rwIm3DDestroyPlatformTransformPipeline
mov eax, dword ptr ds:[unk_c9c07c]
add esp, 8
dec eax
mov dword ptr ds:[unk_c9c07c], eax
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
